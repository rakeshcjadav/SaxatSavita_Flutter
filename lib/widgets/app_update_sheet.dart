import 'package:flutter/material.dart';

class AppUpdateSheetAction {
  const AppUpdateSheetAction({
    required this.label,
    required this.onPressed,
    this.filled = false,
  });

  final String label;
  final void Function(BuildContext sheetContext) onPressed;
  final bool filled;
}

Future<T?> showAppUpdateSheet<T>({
  required BuildContext context,
  required IconData icon,
  required String title,
  required String message,
  required List<AppUpdateSheetAction> actions,
  String? detail,
  Color? iconColor,
  bool dismissible = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: dismissible,
    enableDrag: dismissible,
    showDragHandle: dismissible,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (sheetContext) {
      return AppUpdateSheet(
        icon: icon,
        title: title,
        message: message,
        detail: detail,
        iconColor: iconColor,
        actions: actions,
        showHandleSpacing: !dismissible,
      );
    },
  );
}

class AppUpdateSheet extends StatelessWidget {
  const AppUpdateSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actions,
    this.detail,
    this.iconColor,
    this.showHandleSpacing = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? detail;
  final Color? iconColor;
  final List<AppUpdateSheetAction> actions;
  final bool showHandleSpacing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = iconColor ?? colorScheme.primary;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, showHandleSpacing ? 20 : 8, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    title,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
          if (detail != null && detail!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.priority_high,
                    color: colorScheme.onErrorContainer,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      detail!,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onErrorContainer,
                        fontWeight: FontWeight.w600,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
          ..._buildActions(context),
        ],
      ),
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    final widgets = <Widget>[];
    for (var i = 0; i < actions.length; i++) {
      final action = actions[i];
      if (i > 0) {
        widgets.add(const SizedBox(height: 8));
      }
      widgets.add(
        action.filled
            ? FilledButton(
              onPressed: () => action.onPressed(context),
              child: Text(action.label),
            )
            : OutlinedButton(
              onPressed: () => action.onPressed(context),
              child: Text(action.label),
            ),
      );
    }
    return widgets;
  }
}
