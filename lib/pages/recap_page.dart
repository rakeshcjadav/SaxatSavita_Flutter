import 'dart:io';
import 'dart:ui' as ui;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saxatsavita_flutter/components/appbar.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';
import 'package:saxatsavita_flutter/services/analytics_service.dart';
import 'package:saxatsavita_flutter/services/kiranlistservice.dart';
import 'package:saxatsavita_flutter/services/reading_history_service.dart';
import 'package:saxatsavita_flutter/services/recap_service.dart';
import 'package:saxatsavita_flutter/services/utils.dart';
import 'package:saxatsavita_flutter/widgets/daily_quiz_leaderboard_tile.dart';
import 'package:saxatsavita_flutter/widgets/recap_month_story.dart';
import 'package:saxatsavita_flutter/widgets/recap_month_theme.dart';
import 'package:saxatsavita_flutter/widgets/recap_year_story.dart';
import 'package:share_plus/share_plus.dart';

class RecapPage extends StatefulWidget {
  const RecapPage({super.key, this.launchArgs});

  final RecapLaunchArgs? launchArgs;

  @override
  State<RecapPage> createState() => _RecapPageState();
}

class _RecapPageState extends State<RecapPage>
    with SingleTickerProviderStateMixin {
  final RecapService _recapService = RecapService();
  final GlobalKey _shareKey = GlobalKey();
  late final TabController _tabController;
  late RecapPeriod _period;
  RecapStats? _stats;
  List<int> _years = [DateTime.now().year];
  bool _isLoading = true;
  bool _needsSignIn = false;
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    AnalyticsService().logScreenView(screenName: 'recap_page');
    final launched = widget.launchArgs?.period;
    _period = launched ?? RecapPeriod.defaultMonth();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: _period.isMonth ? 0 : 1,
    );
    _tabController.addListener(_onTabChanged);
    _load();
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final next =
        _tabController.index == 0
            ? RecapPeriod.defaultMonth()
            : RecapPeriod.defaultYear();
    if (next == _period) return;
    setState(() => _period = next);
    _load();
  }

  Future<void> _load() async {
    if (mounted) setState(() => _isLoading = true);
    try {
      final years = await _recapService.availableYears();
      await _ensureKiranLists();
      final stats = await _recapService.load(_period);
      final history = await ReadingHistoryService.loadReadingHistory();
      final signedOut = FirebaseAuth.instance.currentUser == null;
      if (_period.isComplete) {
        await _recapService.markSeen(_period);
      }
      if (!mounted) return;
      setState(() {
        _years = {...years, DateTime.now().year, _period.year}.toList()..sort();
        _stats = stats;
        _needsSignIn = signedOut && history.isEmpty && stats.isEmpty;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading recap: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _periodTitle(AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toString();
    if (_period.isMonth) {
      return DateFormat.yMMMM(locale).format(_period.start);
    }
    return DateFormat.y(locale).format(_period.start);
  }

  Future<Uint8List?> _captureShareImage() async {
    try {
      await WidgetsBinding.instance.endOfFrame;
      final boundary =
          _shareKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) return null;
      final image = await boundary.toImage(pixelRatio: 2.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      debugPrint('Error capturing recap image: $e');
      return null;
    }
  }

  Future<void> _shareRecap() async {
    final stats = _stats;
    if (stats == null || !stats.hasShareableActivity || _sharing) return;
    setState(() => _sharing = true);
    try {
      final bytes = await _captureShareImage();
      if (bytes == null) return;
      final directory = await getTemporaryDirectory();
      final path =
          '${directory.path}/recap_${DateTime.now().millisecondsSinceEpoch}.png';
      await File(path).writeAsBytes(bytes);
      if (!mounted) return;
      await SharePlus.instance.share(
        ShareParams(
          text: AppLocalizations.of(context)!.recap_share_text,
          files: [XFile(path)],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${AppLocalizations.of(context)!.error_sharing_image}: $e',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  Future<void> _saveRecap() async {
    final stats = _stats;
    if (stats == null || !stats.hasShareableActivity) return;
    try {
      final album = AppLocalizations.of(context)!.album_name;
      final bytes = await _captureShareImage();
      if (bytes == null) return;
      await Gal.putImageBytes(bytes, album: album);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.recap_image_saved),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.error_saving_image(e.toString()),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canShare = _stats?.hasShareableActivity == true;
    return Scaffold(
      backgroundColor:
          _period.isMonth
              ? RecapMonthTheme.of(_period.month ?? DateTime.now().month).page
              : const Color(0xFFFFF6EA),
      appBar: buildAppBar(
        context,
        title: l10n.recap,
        extraActions: [
          if (canShare)
            IconButton(
              icon: const Icon(Icons.share),
              tooltip: l10n.recap_share,
              onPressed: _sharing ? null : _shareRecap,
            ),
          if (canShare && !kIsWeb)
            IconButton(
              icon: const Icon(Icons.download),
              tooltip: l10n.recap_save,
              onPressed: _saveRecap,
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: l10n.recap_month_tab),
            Tab(text: l10n.recap_year_tab),
          ],
        ),
      ),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                onRefresh: _load,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildPeriodPicker(l10n),
                      const SizedBox(height: 12),
                      if (_needsSignIn)
                        _buildSignInPrompt(l10n)
                      else if (_stats == null || _stats!.isEmpty)
                        RecapEmptyView(l10n: l10n)
                      else
                        RecapStatsView(
                          stats: _stats!,
                          periodTitle: _periodTitle(l10n),
                          shareKey: _shareKey,
                        ),
                    ],
                  ),
                ),
              ),
    );
  }

  Future<void> _ensureKiranLists() async {
    final service = KiranListService();
    for (var part = 1; part <= 5; part++) {
      try {
        await service.loadPart('saxatsavita', 'part$part');
      } catch (e) {
        debugPrint('Recap kiran list load failed for part $part: $e');
      }
    }
  }

  Widget _buildPeriodPicker(AppLocalizations l10n) {
    final months = List<int>.generate(12, (i) => i + 1);
    final locale = Localizations.localeOf(context).toString();
    final years = {..._years, _period.year}.toList()..sort();
    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<int>(
            key: ValueKey('recap-year-${_period.year}-${_period.kind}'),
            initialValue: _period.year,
            decoration: InputDecoration(
              labelText: l10n.year,
              border: const OutlineInputBorder(),
            ),
            items: [
              for (final year in years)
                DropdownMenuItem(value: year, child: Text('$year')),
            ],
            onChanged: (year) {
              if (year == null) return;
              setState(() {
                _period =
                    _period.isMonth
                        ? RecapPeriod.month(
                          year: year,
                          month: _period.month ?? DateTime.now().month,
                        )
                        : RecapPeriod.year(year: year);
              });
              _load();
            },
          ),
        ),
        if (_period.isMonth) ...[
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonFormField<int>(
              key: ValueKey('recap-month-${_period.year}-${_period.month}'),
              initialValue: _period.month,
              decoration: InputDecoration(
                labelText: l10n.month,
                border: const OutlineInputBorder(),
              ),
              items: [
                for (final month in months)
                  DropdownMenuItem(
                    value: month,
                    child: Text(
                      DateFormat.MMMM(locale).format(DateTime(2026, month)),
                    ),
                  ),
              ],
              onChanged: (month) {
                if (month == null) return;
                setState(() {
                  _period = RecapPeriod.month(year: _period.year, month: month);
                });
                _load();
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSignInPrompt(AppLocalizations l10n) {
    return DashboardOutlinedCard(
      child: Column(
        children: [
          Text(
            l10n.login_required,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(l10n.login_to_sync_progress, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Utils.showLoginWarningDialog(context),
            child: Text(l10n.login_required),
          ),
        ],
      ),
    );
  }
}

class RecapEmptyView extends StatelessWidget {
  const RecapEmptyView({super.key, required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardOutlinedCard(
      child: Column(
        children: [
          Icon(
            Icons.insights_outlined,
            size: 40,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.recap_empty,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(l10n.recap_empty_hint, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class RecapStatsView extends StatelessWidget {
  const RecapStatsView({
    super.key,
    required this.stats,
    required this.periodTitle,
    required this.shareKey,
  });

  final RecapStats stats;
  final String periodTitle;
  final GlobalKey shareKey;

  @override
  Widget build(BuildContext context) {
    if (!stats.period.isMonth) {
      return RecapYearStory(
        stats: stats,
        periodTitle: periodTitle,
        shareKey: shareKey,
      );
    }
    return RecapMonthStory(
      stats: stats,
      periodTitle: periodTitle,
      shareKey: shareKey,
    );
  }
}
