import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:saxatsavita_flutter/components/appbar.dart';
import 'package:saxatsavita_flutter/components/drawer.dart';
import 'package:saxatsavita_flutter/models/kiraninfo_model.dart';
import 'package:saxatsavita_flutter/models/reading_history_model.dart';
import 'package:saxatsavita_flutter/services/dashboard_service.dart';
import 'package:saxatsavita_flutter/models/user_profile_model.dart';
import 'package:saxatsavita_flutter/services/analytics_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';
import 'package:saxatsavita_flutter/services/kiranlistservice.dart';
import 'package:saxatsavita_flutter/services/kiran_quiz_service.dart';
import 'package:saxatsavita_flutter/services/daily_quiz_service.dart';
import 'package:saxatsavita_flutter/models/daily_quiz_model.dart';
import 'package:saxatsavita_flutter/models/daily_quiz_leaderboard_model.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';
import 'package:saxatsavita_flutter/services/daily_quiz_leaderboard_service.dart';
import 'package:saxatsavita_flutter/services/recap_service.dart';
import 'package:saxatsavita_flutter/widgets/daily_quiz_leaderboard_tile.dart';

class DashboardPage extends StatefulWidget {
  final bool showScaffold;

  const DashboardPage({super.key, this.showScaffold = true});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final DashboardService _dashboardService = DashboardService();
  bool _isLoading = true;
  DashboardStatistics? _statistics;
  UserProfile? _userProfile;
  int _quizPoints = 0;
  int _quizzesCompleted = 0;
  bool _dailyQuizEnabled = false;
  DailyQuizResult? _dailyQuizResult;
  int _dailyQuizStreak = 0;
  DailyQuizLeaderboardSnapshot _dailyLeaderboard =
      DailyQuizLeaderboardSnapshot.unsignedIn;
  RecapPeriod? _readyRecap;

  @override
  void initState() {
    super.initState();
    AnalyticsService().logScreenView(screenName: 'dashboard_page');
    _loadDashboardData();
    _loadReadyRecap();
  }

  Future<void> _loadDashboardData() async {
    if (mounted) setState(() => _isLoading = true);

    try {
      final stats = await _dashboardService.getDashboardStatistics();
      final profile = await _dashboardService.getUserProfile();
      final quizPoints = await KiranQuizService().totalPoints();
      final quizzesCompleted = await KiranQuizService().completedQuizCount();
      final dailyEnabled = DailyQuizService().isEnabled;
      final dailyResult =
          dailyEnabled ? await DailyQuizService().resultForToday() : null;
      final dailyStreak =
          dailyEnabled ? await DailyQuizService().currentStreak() : 0;
      DailyQuizLeaderboardSnapshot dailyLeaderboard =
          DailyQuizLeaderboardSnapshot.unsignedIn;
      if (dailyEnabled) {
        try {
          dailyLeaderboard = await DailyQuizLeaderboardService().loadDaily();
        } catch (e) {
          debugPrint('Error loading daily quiz leaderboard: $e');
          dailyLeaderboard =
              FirebaseAuth.instance.currentUser == null
                  ? DailyQuizLeaderboardSnapshot.unsignedIn
                  : const DailyQuizLeaderboardSnapshot();
        }
      }

      if (mounted) {
        setState(() {
          _statistics = stats;
          _userProfile = profile;
          _quizPoints = quizPoints;
          _quizzesCompleted = quizzesCompleted;
          _dailyQuizEnabled = dailyEnabled;
          _dailyQuizResult = dailyResult;
          _dailyQuizStreak = dailyStreak;
          _dailyLeaderboard = dailyLeaderboard;
          _isLoading = false;
        });
      }
      _loadReadyRecap();
    } catch (e) {
      debugPrint('Error loading dashboard data: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    final body =
        _isLoading
            ? const Center(child: CircularProgressIndicator())
            : orientation == Orientation.portrait
            ? RefreshIndicator(
              onRefresh: _loadDashboardData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWelcomeCard(),
                    if (_dailyQuizEnabled) ...[
                      const SizedBox(height: 8),
                      _buildDailyQuizCard(),
                      const SizedBox(height: 8),
                    ],
                    if (_readyRecap != null) ...[
                      _buildRecapReadyCard(),
                      const SizedBox(height: 8),
                    ],
                    _buildStreakCard(),
                    const SizedBox(height: 16),
                    _buildQuickActionsGrid(),
                    const SizedBox(height: 16),
                    _buildReadingStatsCards(),
                    _buildActivePlanCard(),
                    _buildWeeklyChartCard(),
                    _buildRecentActivityCard(),
                  ],
                ),
              ),
            )
            : _buildLandscapeDashboard();

    if (!widget.showScaffold) {
      return body;
    }

    return Scaffold(
      appBar: buildAppBar(
        context,
        title: AppLocalizations.of(context)!.dashboard,
        actionItems: [ActionOptions.settings],
        extraActions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: AppLocalizations.of(context)!.refresh,
            onPressed: _isLoading ? null : _loadDashboardData,
          ),
        ],
      ),
      drawer: MyDrawer(
        items: [
          DrawerItem.aashirvachan,
          DrawerItem.notes,
          DrawerItem.search,
          DrawerItem.dailyQuiz,
          DrawerItem.haribhakts,
          DrawerItem.readingPlans,
          DrawerItem.readingHistory,
          DrawerItem.recap,
          DrawerItem.quotesImageGenerator,
          DrawerItem.savedSuvichars,
          DrawerItem.profile,
          DrawerItem.welcomeTour,
          DrawerItem.marketingShowcase,
          DrawerItem.migration,
          DrawerItem.adminpanel,
          DrawerItem.logout,
        ],
      ),
      body: body,
    );
  }

  Widget _buildWelcomeCard() {
    final colors = Theme.of(context).colorScheme;
    final greetingType = _dashboardService.getTimeBasedGreeting();
    final greeting = switch (greetingType) {
      GreetingType.morning => AppLocalizations.of(context)!.goodMorning,
      GreetingType.afternoon => AppLocalizations.of(context)!.goodAfternoon,
      GreetingType.evening => AppLocalizations.of(context)!.goodEvening,
    };
    final userName =
        '${_userProfile?.firstName ?? ''} ${_userProfile?.lastName ?? ''}'
            .trim();
    final user = FirebaseAuth.instance.currentUser;

    return DashboardOutlinedCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: colors.primary,
            backgroundImage:
                user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
            child:
                user?.photoURL == null
                    ? Text(
                      userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: colors.onPrimary,
                      ),
                    )
                    : null,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  userName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: colors.primary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                if (_userProfile?.city != null &&
                    _userProfile!.city.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    _userProfile!.city,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontSize: 16,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _loadReadyRecap() async {
    try {
      final period = await RecapService().readyUnseenPeriod();
      if (mounted) setState(() => _readyRecap = period);
    } catch (e) {
      debugPrint('Error loading ready recap: $e');
    }
  }

  Future<void> _openReadyRecap() async {
    final period = _readyRecap;
    if (period == null) return;
    await Navigator.of(
      context,
    ).pushNamed('/recap', arguments: RecapLaunchArgs(period: period));
    if (mounted) _loadReadyRecap();
  }

  Widget _buildRecapReadyCard() {
    final l10n = AppLocalizations.of(context)!;
    return DashboardOutlinedCard(
      onTap: _openReadyRecap,
      child: Row(
        children: [
          Icon(
            Icons.insights_outlined,
            color: Theme.of(context).colorScheme.primary,
            size: 32,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.recap_dashboard_title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(l10n.recap_dashboard_body),
              ],
            ),
          ),
          TextButton(onPressed: _openReadyRecap, child: Text(l10n.recap_open)),
        ],
      ),
    );
  }

  Future<void> _openDailyQuiz() async {
    await Navigator.of(context).pushNamed('/daily-quiz');
    if (mounted) _loadDashboardData();
  }

  Future<void> _openDailyQuizLeaderboard() async {
    await Navigator.of(context).pushNamed('/daily-quiz-leaderboard');
    if (mounted) _loadDashboardData();
  }

  Widget _buildDailyQuizCard() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final completed = _dailyQuizResult != null;
    final score = _dailyQuizResult?.score ?? 0;
    final total = _dailyQuizResult?.total ?? 5;
    final locale = Localizations.localeOf(context).toString();
    final dateLabel = DateFormat.MMMd(locale).format(DateTime.now());
    final statusLabel =
        completed
            ? l10n.daily_quiz_completed
            : l10n.daily_quiz_questions_count(5);

    return DashboardOutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: colors.primary,
                child: Icon(
                  completed ? Icons.check : Icons.auto_awesome,
                  size: 28,
                  color: colors.onPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.daily_quiz_intro_title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$dateLabel · $statusLabel',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...List.generate(5, (index) {
                    final filled = completed && index < score;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Icon(
                        filled ? Icons.circle : Icons.circle_outlined,
                        size: 14,
                        color:
                            filled
                                ? colors.primary
                                : colors.onSurfaceVariant.withValues(
                                  alpha: 0.45,
                                ),
                      ),
                    );
                  }),
                  if (completed)
                    Text(
                      l10n.quiz_score(score, total),
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge?.copyWith(color: colors.primary),
                    ),
                ],
              ),
              if (_dailyQuizStreak > 0)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      size: 18,
                      color: Colors.orange.shade700,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.daily_quiz_streak_count(_dailyQuizStreak),
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: colors.primary),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _openDailyQuiz,
              child: Text(
                completed ? l10n.daily_quiz_review : l10n.daily_quiz_start,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Divider(height: 1, color: colors.outline.withValues(alpha: 0.22)),
          const SizedBox(height: 12),
          DailyQuizLeaderboardPreviewCard(
            snapshot: _dailyLeaderboard,
            onSeeAll: _openDailyQuizLeaderboard,
            onSignIn: () => Navigator.of(context).pushNamed('/login'),
            embedded: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStreakCard() {
    final colors = Theme.of(context).colorScheme;
    return DashboardOutlinedCard(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStreakItem(
            icon: Icons.local_fire_department,
            label: AppLocalizations.of(context)!.currentStreak,
            value: '${_statistics?.currentStreak ?? 0}',
            color: Colors.orange,
          ),
          const SizedBox(height: 16),
          Container(
            height: 1,
            width: double.infinity,
            color: colors.outline.withValues(alpha: 0.28),
          ),
          const SizedBox(height: 16),
          _buildStreakItem(
            icon: Icons.emoji_events,
            label: AppLocalizations.of(context)!.longestStreak,
            value: '${_statistics?.longestStreak ?? 0}',
            color: Colors.amber,
          ),
        ],
      ),
    );
  }

  Widget _buildStreakItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 32, color: color),
        const SizedBox(width: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colors.primary,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildQuickActionsGrid() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.quickActions,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              _buildQuickActionItem(
                icon: Icons.description,
                label: AppLocalizations.of(context)!.aashirvachan,
                onTap: () => Navigator.pushNamed(context, '/aashirvachan'),
              ),
              _buildQuickActionItem(
                icon: Icons.note,
                label: AppLocalizations.of(context)!.notes,
                onTap: () => Navigator.pushNamed(context, '/notelist'),
              ),
              _buildQuickActionItem(
                icon: Icons.search,
                label: AppLocalizations.of(context)!.search,
                onTap: () => Navigator.pushNamed(context, '/search'),
              ),
              if (_dailyQuizEnabled)
                _buildQuickActionItem(
                  icon: Icons.auto_awesome,
                  label: AppLocalizations.of(context)!.daily_quiz,
                  onTap: _openDailyQuiz,
                ),
              _buildQuickActionItem(
                icon: Icons.calendar_today,
                label: AppLocalizations.of(context)!.reading_plans,
                onTap: () => Navigator.pushNamed(context, '/readingplan'),
              ),
              _buildQuickActionItem(
                icon: Icons.history,
                label: AppLocalizations.of(context)!.reading_history,
                onTap: () => Navigator.pushNamed(context, '/readinghistory'),
              ),
              _buildQuickActionItem(
                icon: Icons.info,
                label: AppLocalizations.of(context)!.information,
                onTap: () => Navigator.pushNamed(context, '/info'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReadingStatsCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            AppLocalizations.of(context)!.readingStatistics,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.timer,
                label: AppLocalizations.of(context)!.totalTime,
                value: _dashboardService.formatReadingTime(
                  _statistics?.totalReadingTimeSeconds ?? 0,
                ),
                color: Colors.blue,
              ),
            ),
            Expanded(
              child: _buildStatCard(
                icon: Icons.book,
                label: AppLocalizations.of(context)!.sessions,
                value: '${_statistics?.totalReadingSessions ?? 0}',
                color: Colors.green,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.today,
                label: AppLocalizations.of(context)!.today,
                value: '${_statistics?.todaysSessions ?? 0}',
                color: Colors.purple,
              ),
            ),
            Expanded(
              child: _buildStatCard(
                icon: Icons.star,
                label: AppLocalizations.of(context)!.kirans,
                value: '${_statistics?.uniqueKiransRead ?? 0}',
                color: Colors.orange,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.quiz,
                label: AppLocalizations.of(context)!.quiz_points,
                value: '$_quizPoints',
                color: Colors.teal,
              ),
            ),
            Expanded(
              child: _buildStatCard(
                icon: Icons.military_tech,
                label: AppLocalizations.of(context)!.quizzes_completed,
                value: '$_quizzesCompleted',
                color: Colors.indigo,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    final colors = Theme.of(context).colorScheme;
    return DashboardOutlinedCard(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildActivePlanCard() {
    final plan = _statistics?.activePlan;
    final colors = Theme.of(context).colorScheme;

    return DashboardOutlinedCard(
      onTap: () => Navigator.pushNamed(context, '/readingplan'),
      child:
          plan == null
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.assignment_outlined,
                        color: colors.primary,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.noActivePlan,
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.noActivePlanMessage,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed:
                          () => Navigator.pushNamed(context, '/readingplan'),
                      icon: const Icon(Icons.add),
                      label: Text(AppLocalizations.of(context)!.createPlan),
                    ),
                  ),
                ],
              )
              : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.assignment, color: colors.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.activePlan,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colors.primary,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: colors.onSurfaceVariant,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    plan.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    plan.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.progress,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: colors.onSurfaceVariant),
                            ),
                            const SizedBox(height: 4),
                            LinearProgressIndicator(
                              value: (_statistics?.planProgress ?? 0) / 100,
                              backgroundColor: colors.surfaceContainerHighest,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${_statistics?.planProgress.toStringAsFixed(0) ?? 0}%',
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
    );
  }

  Widget _buildWeeklyChartCard() {
    return _buildDailyReadingChart();
  }

  Widget _buildDailyReadingChart() {
    final dailyData = _getDailyReadingData();
    final colors = Theme.of(context).colorScheme;

    return DashboardOutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.dailyReadingMinutes,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 8),
          Column(
            children: [
              Text(
                AppLocalizations.of(context)!.dailyChartDescription,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.timeline,
                      size: 12,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context)!.dailyChartLatestRange,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Scrollbar(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                height: 200,
                width: dailyData.length < 7 ? 300 : dailyData.length * 50.0,
                child: LineChart(
                  LineChartData(
                    minX: 0,
                    maxX: (dailyData.length - 1).toDouble(),
                    minY: 0,
                    maxY:
                        dailyData.isEmpty
                            ? 1
                            : dailyData
                                    .map((e) => e.minutes)
                                    .reduce((a, b) => a > b ? a : b) *
                                1.1,
                    clipData: FlClipData.all(),
                    gridData: const FlGridData(show: true),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40,
                          interval: null,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              '${value.toInt()}${AppLocalizations.of(context)!.chartMinutesLabel.substring(0, 2)}',
                              style: const TextStyle(fontSize: 10),
                            );
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            final index = value.toInt();
                            if (index >= 0 && index < dailyData.length) {
                              final date = dailyData[index].date;
                              final hasData = dailyData[index].minutes > 0;

                              final isMostRecentWithData = _isMostRecentDate(
                                date,
                                dailyData,
                              );
                              if (isMostRecentWithData ||
                                  _isToday(date) ||
                                  _isYesterday(date)) {
                                final label =
                                    isMostRecentWithData && !_isToday(date)
                                        ? _getMostRecentDateLabel(date, hasData)
                                        : _getIntuitiveDateLabel(date);
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    label,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 9,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              }

                              final shouldShow =
                                  dailyData.length > 20
                                      ? index % 7 == 0
                                      : dailyData.length > 10
                                      ? index % 3 == 0
                                      : true;

                              if (shouldShow ||
                                  index == 0 ||
                                  index == dailyData.length - 1) {
                                final label = _getIntuitiveDateLabel(date);
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    label,
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withValues(alpha: 0.7),
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                );
                              }
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: Border.all(
                        color: Theme.of(
                          context,
                        ).colorScheme.outline.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots:
                            dailyData.asMap().entries.map((entry) {
                              return FlSpot(
                                entry.key.toDouble(),
                                entry.value.minutes,
                              );
                            }).toList(),
                        isCurved: true,
                        curveSmoothness: 0.3,
                        color: Theme.of(context).colorScheme.primary,
                        barWidth: 3,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) {
                            final isToday = index == 0;
                            return FlDotCirclePainter(
                              radius: isToday ? 6 : 4,
                              color:
                                  isToday
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context).colorScheme.primary
                                          .withValues(alpha: 0.8),
                              strokeWidth: isToday ? 3 : 2,
                              strokeColor:
                                  Theme.of(context).colorScheme.surface,
                            );
                          },
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.1),
                        ),
                        preventCurveOverShooting: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Landscape layout: two-column arrangement for wider screens.
  Widget _buildLandscapeDashboard() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left column: welcome, streaks and quick actions
            Expanded(
              flex: 2,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildWelcomeCard(),
                    if (_dailyQuizEnabled) ...[
                      const SizedBox(height: 12),
                      _buildDailyQuizCard(),
                    ],
                    if (_readyRecap != null) ...[
                      const SizedBox(height: 12),
                      _buildRecapReadyCard(),
                    ],
                    const SizedBox(height: 12),
                    _buildQuickActionsGrid(),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Right column: stats, active plan, charts and recent activity
            Expanded(
              flex: 3,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildStreakCard(),
                    const SizedBox(height: 12),
                    _buildReadingStatsCards(),
                    const SizedBox(height: 12),
                    _buildActivePlanCard(),
                    const SizedBox(height: 12),
                    _buildWeeklyChartCard(),
                    const SizedBox(height: 12),
                    _buildRecentActivityCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivityCard() {
    final colors = Theme.of(context).colorScheme;
    final recentHistory =
        (_statistics?.recentHistory ?? [])
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return DashboardOutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.recentActivity,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 12),
          if (recentHistory.isEmpty)
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.history,
                      size: 48,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context)!.noActivityYet,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recentHistory.length.clamp(0, 5),
              separatorBuilder:
                  (_, _) =>
                      Divider(color: colors.outline.withValues(alpha: 0.18)),
              itemBuilder: (context, index) {
                final history = recentHistory[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  tileColor: Colors.transparent,
                  title: Text(
                    _getKiranTitle(history),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: colors.primary),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        history.category,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _dashboardService.formatReadingTime(
                              history.durationSeconds,
                            ),
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colors.primary,
                            ),
                          ),
                          Text(
                            _formatDate(history.createdAt),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          const SizedBox(height: 12),
          if (recentHistory.length > 5)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed:
                    () => Navigator.pushNamed(context, '/readinghistory'),
                child: Text(AppLocalizations.of(context)!.viewAll),
              ),
            ),
        ],
      ),
    );
  }

  String _getKiranTitle(ReadingHistory history) {
    final KiranInfo kiranInfo = KiranListService().getKiranInfo(
      history.partNumber,
      history.kiranIndex,
    );
    return '${kiranInfo.number} ${kiranInfo.title}';
    //final kiranUserInfo = KiranListService().getKiranList(history.partNumber).list. (history.kiranIndex);
    //return kiranUserInfo?.title ?? 'Kiran ${history.kiranIndex}';
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateDay = DateTime(date.year, date.month, date.day);

    if (dateDay == today) {
      return 'Today';
    } else if (dateDay == yesterday) {
      return 'Yesterday';
    } else {
      final daysDifference = today.difference(dateDay).inDays;

      if (daysDifference < 7 && daysDifference > 0) {
        // Show weekday name for dates within the last week (localized)
        return DateFormat(
          'EEE',
          Localizations.localeOf(context).toString(),
        ).format(date);
      } else {
        // Show date for older dates
        return '${date.day}/${date.month}/${date.year}';
      }
    }
  }

  // Helper methods for daily reading chart
  List<DailyReadingData> _getDailyReadingData() {
    final recentHistory = _statistics?.recentHistory ?? [];
    final Map<DateTime, double> dailyMinutes = {};

    for (final history in recentHistory) {
      final date = DateTime(
        history.createdAt.year,
        history.createdAt.month,
        history.createdAt.day,
      );
      dailyMinutes[date] =
          (dailyMinutes[date] ?? 0) + (history.durationSeconds / 60);
    }

    final today = DateTime.now();
    DateTime? mostRecentDate;

    if (dailyMinutes.isNotEmpty) {
      mostRecentDate = dailyMinutes.keys.reduce((a, b) => a.isAfter(b) ? a : b);
    }

    final startDate = mostRecentDate ?? today;
    final normalizedStartDate = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
    );

    final List<DailyReadingData> result = [];

    for (int i = 0; i < 30; i++) {
      final date = normalizedStartDate.subtract(Duration(days: i));
      final minutes = dailyMinutes[date] ?? 0.0;
      result.add(DailyReadingData(date, minutes));
    }

    return result;
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  bool _isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;
  }

  String _getIntuitiveDateLabel(DateTime date) {
    if (_isToday(date)) {
      return AppLocalizations.of(context)!.today;
    } else if (_isYesterday(date)) {
      return AppLocalizations.of(context)!.yesterday;
    } else {
      final now = DateTime.now();
      final difference = now.difference(date).inDays;

      if (difference <= 7) {
        return DateFormat('EEE').format(date);
      } else if (difference <= 30) {
        return DateFormat('dd/MM').format(date);
      } else {
        return DateFormat('MM/yy').format(date);
      }
    }
  }

  String _getMostRecentDateLabel(DateTime date, bool hasData) {
    if (!hasData) {
      return _getIntuitiveDateLabel(date);
    }

    final latestLabel = AppLocalizations.of(context)!.latest;

    if (_isToday(date)) {
      return '$latestLabel (${AppLocalizations.of(context)!.today})';
    } else if (_isYesterday(date)) {
      return '$latestLabel (${AppLocalizations.of(context)!.yesterday})';
    } else {
      final now = DateTime.now();
      final difference = now.difference(date).inDays;

      if (difference <= 7) {
        return '$latestLabel (${DateFormat('EEE', Localizations.localeOf(context).toString()).format(date)})';
      } else {
        return '$latestLabel (${DateFormat('dd/MM').format(date)})';
      }
    }
  }

  bool _isMostRecentDate(DateTime date, List<DailyReadingData> dailyData) {
    if (dailyData.isEmpty) return false;
    return dailyData.first.date.isAtSameMomentAs(date) &&
        dailyData.first.minutes > 0;
  }
}

class DailyReadingData {
  final DateTime date;
  final double minutes;

  DailyReadingData(this.date, this.minutes);
}
