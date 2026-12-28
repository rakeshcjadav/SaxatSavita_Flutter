import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';
import 'package:saxatsavita_flutter/services/remote_config_service.dart';
import 'package:saxatsavita_flutter/widgets/app_update_sheet.dart';

class InAppUpdateService {
  static final InAppUpdateService _instance = InAppUpdateService._internal();
  factory InAppUpdateService() => _instance;
  InAppUpdateService._internal();

  static bool _startupCheckScheduled = false;

  /// Schedule a single automatic update check after the main UI is shown.
  void scheduleStartupCheck(BuildContext context) {
    if (_startupCheckScheduled || kIsWeb || !Platform.isAndroid) {
      return;
    }
    _startupCheckScheduled = true;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 3));
      if (context.mounted) {
        await checkForUpdate(context, isManualCheck: false);
      }
    });
  }

  /// Check for available updates
  Future<void> checkForUpdate(
    BuildContext context, {
    bool isManualCheck = false,
  }) async {
    try {
      if (Platform.isAndroid) {
        await _checkAndroidUpdate(context, isManualCheck: isManualCheck);
      } else if (Platform.isIOS) {
        await _checkIOSUpdate(context, isManualCheck: isManualCheck);
      }
    } catch (e) {
      debugPrint('Error checking for updates: $e');
      if (isManualCheck && context.mounted) {
        _handleUpdateError(context, e);
      }
    }
  }

  /// Check for Android updates using Google Play In-App Updates
  Future<void> _checkAndroidUpdate(
    BuildContext context, {
    bool isManualCheck = false,
  }) async {
    // Play In-App Updates only work on release builds installed from Play.
    if (kDebugMode) {
      debugPrint(
        'Skipping in-app update check in debug mode. '
        'Install a Play Store release build to test updates.',
      );
      if (isManualCheck && context.mounted) {
        _handleUpdateError(
          context,
          'ERROR_APP_NOT_OWNED: In-app updates require a Play Store release build.',
        );
      }
      return;
    }

    try {
      final updateInfo = await InAppUpdate.checkForUpdate();
      _logUpdateInfo(updateInfo, isManualCheck: isManualCheck);

      switch (updateInfo.updateAvailability) {
        case UpdateAvailability.updateAvailable:
          if (!context.mounted) return;

          if (updateInfo.immediateUpdateAllowed ||
              updateInfo.flexibleUpdateAllowed) {
            await _showUpdateDialog(
              context,
              updateInfo,
              isManualCheck: isManualCheck,
            );
          } else {
            debugPrint(
              'Update available on Play but in-app flow not allowed. '
              'Opening Play Store fallback.',
            );
            await _showPlayStoreUpdateDialog(context, isManualCheck: isManualCheck);
          }
        case UpdateAvailability.developerTriggeredUpdateInProgress:
          debugPrint('Resuming in-progress Play in-app update');
          if (context.mounted) {
            await _performUpdate(context, updateInfo);
          }
        case UpdateAvailability.updateNotAvailable:
        case UpdateAvailability.unknown:
          final remoteConfigHasUpdate = await _remoteConfigIndicatesNewerVersion();
          if (remoteConfigHasUpdate && context.mounted) {
            debugPrint(
              'Play API reported no in-app update; Remote Config indicates '
              'a newer version. Showing Play Store fallback.',
            );
            await _showPlayStoreUpdateDialog(context, isManualCheck: isManualCheck);
          } else if (isManualCheck && context.mounted) {
            _showNoUpdateDialog(context);
          }
      }
    } catch (e) {
      debugPrint('Android update check failed: $e');
      debugPrint(
        'Manual check: $isManualCheck, Context mounted: ${context.mounted}',
      );
      if (isManualCheck && context.mounted) {
        _handleUpdateError(context, e);
      } else if (!isManualCheck) {
        debugPrint(
          'Automatic check failed - suppressing error dialog to avoid interrupting user',
        );
      }
    }
  }

  void _logUpdateInfo(AppUpdateInfo updateInfo, {required bool isManualCheck}) {
    debugPrint(
      'In-app update check (manual=$isManualCheck): $updateInfo',
    );
  }

  Future<bool> _remoteConfigIndicatesNewerVersion() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final remoteConfig = RemoteConfigService();
      return remoteConfig.hasNewerVersion(packageInfo.version);
    } catch (e) {
      debugPrint('Remote Config version check failed: $e');
      return false;
    }
  }

  Future<void> _showPlayStoreUpdateDialog(
    BuildContext context, {
    bool isManualCheck = false,
  }) async {
    final localizations = AppLocalizations.of(context)!;
    final remoteConfig = RemoteConfigService();

    return showAppUpdateSheet<void>(
      context: context,
      icon: Icons.system_update,
      title: localizations.updateAvailable,
      message:
          remoteConfig.updateMessage.isNotEmpty
              ? remoteConfig.updateMessage
              : localizations.updateAvailableMessage,
      actions: [
        AppUpdateSheetAction(
          label: localizations.later,
          onPressed: (sheetContext) => Navigator.of(sheetContext).pop(),
        ),
        AppUpdateSheetAction(
          label: localizations.updateNow,
          filled: true,
          onPressed: (sheetContext) async {
            Navigator.of(sheetContext).pop();
            await _openPlayStore();
          },
        ),
      ],
    );
  }

  /// Check for iOS updates by directing to App Store
  Future<void> _checkIOSUpdate(
    BuildContext context, {
    bool isManualCheck = false,
  }) async {
    try {
      // For iOS, we can't check programmatically, so we show an option to visit App Store
      if (isManualCheck && context.mounted) {
        await _showIOSUpdateDialog(context);
      }
    } catch (e) {
      debugPrint('iOS update check failed: $e');
      if (isManualCheck && context.mounted) {
        _showErrorDialog(context, e.toString());
      }
    }
  }

  void showUpdateDialog(
    BuildContext context,
    AppUpdateInfo updateInfo, {
    bool isManualCheck = false,
  }) {
    _showUpdateDialog(context, updateInfo, isManualCheck: isManualCheck);
  }

  /// Show update sheet for Android
  Future<void> _showUpdateDialog(
    BuildContext context,
    AppUpdateInfo updateInfo, {
    bool isManualCheck = false,
  }) async {
    final localizations = AppLocalizations.of(context)!;

    final isCritical = updateInfo.immediateUpdateAllowed;
    return showAppUpdateSheet<void>(
      context: context,
      icon: Icons.system_update,
      title: localizations.updateAvailable,
      message: localizations.updateAvailableMessage,
      detail: isCritical ? localizations.criticalUpdateMessage : null,
      dismissible: !isCritical,
      actions: [
        if (!isCritical)
          AppUpdateSheetAction(
            label: localizations.later,
            onPressed: (sheetContext) => Navigator.of(sheetContext).pop(),
          ),
        AppUpdateSheetAction(
          label: localizations.updateNow,
          filled: true,
          onPressed: (sheetContext) async {
            Navigator.of(sheetContext).pop();
            await _performUpdate(context, updateInfo);
          },
        ),
      ],
    );
  }

  /// Show iOS update sheet
  Future<void> _showIOSUpdateDialog(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;

    return showAppUpdateSheet<void>(
      context: context,
      icon: Icons.system_update,
      title: localizations.checkForUpdates,
      message: localizations.iOSUpdateMessage,
      actions: [
        AppUpdateSheetAction(
          label: localizations.cancel,
          onPressed: (sheetContext) => Navigator.of(sheetContext).pop(),
        ),
        AppUpdateSheetAction(
          label: localizations.openAppStore,
          filled: true,
          onPressed: (sheetContext) async {
            Navigator.of(sheetContext).pop();
            await _openAppStore();
          },
        ),
      ],
    );
  }

  /// Show no update available sheet
  void _showNoUpdateDialog(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    showAppUpdateSheet<void>(
      context: context,
      icon: Icons.check_circle,
      title: localizations.upToDate,
      message: localizations.noUpdateAvailable,
      actions: [
        AppUpdateSheetAction(
          label: localizations.ok,
          filled: true,
          onPressed: (sheetContext) => Navigator.of(sheetContext).pop(),
        ),
      ],
    );
  }

  /// Handle update errors with specific error messages
  void _handleUpdateError(BuildContext context, dynamic error) {
    debugPrint('_handleUpdateError called with: $error');
    final localizations = AppLocalizations.of(context)!;
    String errorMessage;
    String errorTitle = localizations.error;

    // Handle specific error cases
    String errorString = error.toString().toUpperCase();
    if (errorString.contains('ERROR_APP_NOT_OWNED') ||
        errorString.contains('INSTALL ERROR(-10)') ||
        errorString.contains('APP IS NOT OWNED') ||
        (errorString.contains('TASK_FAILURE') && errorString.contains('-10'))) {
      errorTitle = 'Development Mode';
      errorMessage =
          'In-app updates are only available for apps installed from Google Play Store. '
          'This app appears to be installed in debug/development mode. '
          'To test updates, install the app from Google Play Store or use internal testing.';
    } else if (errorString.contains('TASK_FAILURE')) {
      errorMessage =
          'Update service temporarily unavailable. Please try again later or '
          'check the Google Play Store directly for updates.';
    } else if (errorString.contains('UPDATE_NOT_AVAILABLE')) {
      errorMessage = localizations.noUpdateAvailable;
    } else {
      errorMessage = '${localizations.updateCheckFailed}: ${error.toString()}';
    }

    final isDevInstall =
        errorString.contains('ERROR_APP_NOT_OWNED') ||
        errorString.contains('INSTALL ERROR(-10)') ||
        errorString.contains('APP IS NOT OWNED') ||
        (errorString.contains('TASK_FAILURE') && errorString.contains('-10'));

    showAppUpdateSheet<void>(
      context: context,
      icon: isDevInstall ? Icons.info : Icons.error,
      iconColor:
          isDevInstall
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.error,
      title: errorTitle,
      message: errorMessage,
      actions: [
        if (isDevInstall)
          AppUpdateSheetAction(
            label: 'Open Play Store',
            onPressed: (sheetContext) async {
              Navigator.of(sheetContext).pop();
              await _openPlayStore();
            },
          ),
        AppUpdateSheetAction(
          label: localizations.ok,
          filled: true,
          onPressed: (sheetContext) => Navigator.of(sheetContext).pop(),
        ),
      ],
    );
  }

  /// Show error dialog (legacy method for backward compatibility)
  void _showErrorDialog(BuildContext context, String error) {
    _handleUpdateError(context, error);
  }

  /// Perform the actual update
  Future<void> _performUpdate(
    BuildContext context,
    AppUpdateInfo updateInfo,
  ) async {
    try {
      if (updateInfo.immediateUpdateAllowed) {
        await InAppUpdate.performImmediateUpdate();
      } else if (updateInfo.flexibleUpdateAllowed) {
        await InAppUpdate.startFlexibleUpdate();

        InAppUpdate.completeFlexibleUpdate().then((_) {
          if (context.mounted) {
            _showFlexibleUpdateCompleteDialog(context);
          }
        });
      } else if (context.mounted) {
        await _openPlayStore();
      }
    } catch (e) {
      debugPrint('Update failed: $e');
      if (context.mounted) {
        _handleUpdateError(context, e);
      }
    }
  }

  /// Show flexible update complete sheet
  void _showFlexibleUpdateCompleteDialog(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    showAppUpdateSheet<void>(
      context: context,
      icon: Icons.download_done,
      title: localizations.updateReady,
      message: localizations.updateReadyMessage,
      dismissible: false,
      actions: [
        AppUpdateSheetAction(
          label: localizations.later,
          onPressed: (sheetContext) => Navigator.of(sheetContext).pop(),
        ),
        AppUpdateSheetAction(
          label: localizations.restartNow,
          filled: true,
          onPressed: (sheetContext) async {
            Navigator.of(sheetContext).pop();
            await InAppUpdate.completeFlexibleUpdate();
          },
        ),
      ],
    );
  }

  /// Open App Store for iOS
  Future<void> _openAppStore() async {
    // You can find this in App Store Connect after publishing
    const appStoreId = '1444597643'; // Example ID - replace with your actual ID
    final url = 'https://apps.apple.com/app/id$appStoreId';

    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch App Store URL: $url');
    }
  }

  /// Open Google Play Store for Android
  Future<void> _openPlayStore() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final packageName = packageInfo.packageName;
      final url = 'https://play.google.com/store/apps/details?id=$packageName';

      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      } else {
        debugPrint('Could not launch Play Store URL: $url');
      }
    } catch (e) {
      debugPrint('Error opening Play Store: $e');
    }
  }

  /// Check for updates automatically on app start (background check)
  Future<void> checkForUpdateOnAppStart(BuildContext context) async {
    scheduleStartupCheck(context);
  }

  /// Get current app version
  Future<String> getCurrentVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return '${packageInfo.version}+${packageInfo.buildNumber}';
  }

  /// Test error sheet (for debugging purposes)
  void testErrorDialog(BuildContext context) {
    const testError =
        'PlatformException(TASK_FAILURE, -10: Install Error(-10): The app is not owned by any user on this device. An app is "owned" if it has been acquired from Play. (https://developer.android.com/reference/com/google/android/play/core/install/model/InstallErrorCode#ERROR_APP_NOT_OWNED), null, null)';
    _handleUpdateError(context, testError);
  }
}
