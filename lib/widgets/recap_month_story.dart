import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';
import 'package:saxatsavita_flutter/models/kiraninfo_model.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';
import 'package:saxatsavita_flutter/services/kiranlistservice.dart';
import 'package:saxatsavita_flutter/widgets/recap_month_theme.dart';

class RecapMonthStory extends StatelessWidget {
  const RecapMonthStory({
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
    final l10n = AppLocalizations.of(context)!;
    final theme = RecapMonthTheme.of(stats.period.month ?? 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RepaintBoundary(
          key: shareKey,
          child: RecapMonthSharePoster(
            stats: stats,
            periodTitle: periodTitle,
            theme: theme,
          ),
        ),
        const SizedBox(height: 28),
        _ReadingStyleMoment(stats: stats, theme: theme),
        const SizedBox(height: 28),
        if (stats.topKirans.isNotEmpty) ...[
          _FeaturedKiranMoment(stats: stats, theme: theme),
          const SizedBox(height: 28),
          _TopKiransMoment(stats: stats, theme: theme),
          const SizedBox(height: 28),
        ],
        _PartsJourney(stats: stats, theme: theme),
        const SizedBox(height: 28),
        _DayJourney(stats: stats, theme: theme),
        const SizedBox(height: 28),
        _MonthMilestones(stats: stats, theme: theme),
        const SizedBox(height: 16),
        Text(
          l10n.recap_share_text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: theme.deep.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class RecapMonthSharePoster extends StatelessWidget {
  const RecapMonthSharePoster({
    super.key,
    required this.stats,
    required this.periodTitle,
    required this.theme,
  });

  final RecapStats stats;
  final String periodTitle;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final featured =
        stats.topKirans.isEmpty ? null : _kiranInfo(stats.topKirans.first);
    final featuredStat = stats.topKirans.isEmpty ? null : stats.topKirans.first;
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              theme.imageAsset,
              fit: BoxFit.cover,
              alignment: theme.imageAlignment,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: theme.overlay,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 78,
                      height: 78,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: theme.gold, width: 3),
                        image: const DecorationImage(
                          image: AssetImage(
                            'assets/res/z_jogi_swami_avatar.png',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.sakshatSavita,
                            style: const TextStyle(
                              color: Color(0xFFFFE7C2),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            periodTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              height: 1.05,
                            ),
                          ),
                          Text(
                            l10n.recap_month_hero_title,
                            style: const TextStyle(
                              color: Color(0xFFFFE7C2),
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.16),
                        border: Border.all(color: theme.gold),
                      ),
                      child: Icon(theme.icon, color: theme.gold),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  theme.mood(l10n),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: theme.gold,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    _HeroOrb(
                      theme: theme,
                      icon: Icons.auto_stories,
                      value: '${stats.uniqueKirans}',
                      label: l10n.recap_unique_kirans,
                    ),
                    _HeroOrb(
                      theme: theme,
                      icon: Icons.schedule,
                      value: '${stats.totalMinutes}',
                      label: l10n.recap_minutes,
                    ),
                    _HeroOrb(
                      theme: theme,
                      icon: Icons.local_fire_department,
                      value: '${stats.longestStreak}',
                      label: l10n.recap_longest_streak,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  _styleTitle(l10n, stats.topCategory),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.recap_style_explorer_month(stats.uniqueKirans),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFFFE7C2)),
                ),
                Text(
                  l10n.recap_style_steady(stats.daysRead),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFFFE7C2)),
                ),
                if (featured != null && featuredStat != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    width: 64,
                    height: 3,
                    decoration: BoxDecoration(
                      color: theme.gold,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.recap_featured_kiran,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    featured.title.isEmpty
                        ? l10n.recap_part_label(featuredStat.partNumber)
                        : '${featured.number} ${featured.title}'.trim(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      height: 1.3,
                    ),
                  ),
                  if (featured.placeLine.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.recap_kiran_place(featured.placeLine),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFFFFE7C2)),
                    ),
                  ],
                  Text(
                    l10n.recap_returned_times(featuredStat.sessions),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFFFFE7C2)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroOrb extends StatelessWidget {
  const _HeroOrb({
    required this.theme,
    required this.icon,
    required this.value,
    required this.label,
  });

  final RecapMonthTheme theme;
  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.14),
              border: Border.all(
                color: theme.gold.withValues(alpha: 0.9),
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: theme.gold, size: 18),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFFFFE7C2), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ReadingStyleMoment extends StatelessWidget {
  const _ReadingStyleMoment({required this.stats, required this.theme});

  final RecapStats stats;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final weekday =
        stats.favoriteWeekday == null
            ? null
            : DateFormat.EEEE(
              locale,
            ).format(DateTime(2024, 1, stats.favoriteWeekday!));
    return Column(
      children: [
        Container(
          width: 92,
          height: 92,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [theme.gold, theme.accent]),
            boxShadow: [
              BoxShadow(
                color: theme.accent.withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            _styleIcon(stats.topCategory),
            color: Colors.white,
            size: 42,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.recap_style_title,
          style: TextStyle(color: theme.accent, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          _styleTitle(l10n, stats.topCategory),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.ink,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          [
            l10n.recap_style_steady(stats.daysRead),
            if (weekday != null) weekday,
            if (stats.averageSessionMinutes > 0)
              '${l10n.recap_avg_session}: ${stats.averageSessionMinutes} ${l10n.recap_minutes.toLowerCase()}',
          ].join('  ·  '),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.ink.withValues(alpha: 0.75),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _FeaturedKiranMoment extends StatelessWidget {
  const _FeaturedKiranMoment({required this.stats, required this.theme});

  final RecapStats stats;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final top = stats.topKirans.first;
    final info = _kiranInfo(top);
    return Column(
      children: [
        ClipOval(
          child: Image.asset(
            'assets/res/z_jogi_swami_small.png',
            width: 88,
            height: 88,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.recap_featured_kiran,
          style: TextStyle(color: theme.accent, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          info.title.isEmpty
              ? l10n.recap_part_label(top.partNumber)
              : '${info.number} ${info.title}'.trim(),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.ink,
            fontSize: 22,
            fontWeight: FontWeight.w800,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _GlowChip(
              theme: theme,
              icon: Icons.menu_book,
              label: l10n.recap_part_label(top.partNumber),
            ),
            _GlowChip(
              theme: theme,
              icon: Icons.replay,
              label: l10n.recap_returned_times(top.sessions),
            ),
            if (info.placeLine.isNotEmpty)
              _GlowChip(
                theme: theme,
                icon: Icons.place,
                label: l10n.recap_kiran_place(info.placeLine),
              ),
            if (info.date.isNotEmpty)
              _GlowChip(theme: theme, icon: Icons.event, label: info.date),
          ],
        ),
      ],
    );
  }
}

class _TopKiransMoment extends StatelessWidget {
  const _TopKiransMoment({required this.stats, required this.theme});

  final RecapStats stats;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Text(
          l10n.recap_top_kirans,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.ink,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < stats.topKirans.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _KiranRankRow(
              rank: i + 1,
              kiran: stats.topKirans[i],
              theme: theme,
            ),
          ),
      ],
    );
  }
}

class _KiranRankRow extends StatelessWidget {
  const _KiranRankRow({
    required this.rank,
    required this.kiran,
    required this.theme,
  });

  final int rank;
  final RecapKiranStat kiran;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final info = _kiranInfo(kiran);
    final colors = [theme.gold, const Color(0xFF8E99A8), theme.accent];
    final color = colors[(rank - 1).clamp(0, 2)];
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.35),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            '$rank',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                info.title.isEmpty
                    ? l10n.recap_part_label(kiran.partNumber)
                    : '${info.number} ${info.title}'.trim(),
                style: TextStyle(color: theme.ink, fontWeight: FontWeight.w700),
              ),
              Text(
                [
                  l10n.recap_part_label(kiran.partNumber),
                  l10n.recap_returned_times(kiran.sessions),
                  if (info.placeLine.isNotEmpty) info.placeLine,
                ].join(' · '),
                style: TextStyle(color: theme.ink.withValues(alpha: 0.7)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PartsJourney extends StatelessWidget {
  const _PartsJourney({required this.stats, required this.theme});

  final RecapStats stats;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final parts = stats.partSessions.keys.toList()..sort();
    if (parts.isEmpty) return const SizedBox.shrink();
    final maxSessions = stats.partSessions.values.fold<int>(
      1,
      (max, value) => value > max ? value : max,
    );
    return Column(
      children: [
        Text(
          l10n.recap_parts_journey,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.ink,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.recap_parts_explored(stats.partsExplored),
          style: TextStyle(color: theme.ink.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final part in parts)
              _PartBubble(
                part: part,
                sessions: stats.partSessions[part] ?? 0,
                maxSessions: maxSessions,
                color: _partColor(part, theme),
                theme: theme,
              ),
          ],
        ),
      ],
    );
  }
}

class _PartBubble extends StatelessWidget {
  const _PartBubble({
    required this.part,
    required this.sessions,
    required this.maxSessions,
    required this.color,
    required this.theme,
  });

  final int part;
  final int sessions;
  final int maxSessions;
  final Color color;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = 58.0 + (30.0 * sessions / maxSessions);
    return Column(
      children: [
        Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.35),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Text(
            '$part',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 22,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.recap_part_label(part),
          style: TextStyle(fontSize: 11, color: theme.ink),
        ),
      ],
    );
  }
}

class _DayJourney extends StatelessWidget {
  const _DayJourney({required this.stats, required this.theme});

  final RecapStats stats;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final month = stats.period.month ?? 1;
    final daysInMonth = DateTime(stats.period.year, month + 1, 0).day;
    final minutesByDay = <int, int>{};
    stats.dailyMinutes.forEach((day, minutes) {
      if (day.month == month) minutesByDay[day.day] = minutes;
    });
    var bestDay = 1;
    var bestMinutes = 0;
    minutesByDay.forEach((day, minutes) {
      if (minutes > bestMinutes) {
        bestDay = day;
        bestMinutes = minutes;
      }
    });
    final maxMinutes = minutesByDay.values.fold<int>(
      1,
      (max, value) => value > max ? value : max,
    );
    return Column(
      children: [
        Text(
          l10n.recap_month_journey,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.ink,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (bestMinutes > 0) ...[
          const SizedBox(height: 4),
          Text(
            '${l10n.recap_best_day}: ${DateFormat.MMMd(locale).format(DateTime(stats.period.year, month, bestDay))}',
            style: TextStyle(color: theme.ink.withValues(alpha: 0.7)),
          ),
        ],
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 10,
          children: [
            for (var day = 1; day <= daysInMonth; day++)
              _DayOrb(
                day: day,
                minutes: minutesByDay[day] ?? 0,
                maxMinutes: maxMinutes,
                highlight: bestMinutes > 0 && day == bestDay,
                theme: theme,
              ),
          ],
        ),
      ],
    );
  }
}

class _DayOrb extends StatelessWidget {
  const _DayOrb({
    required this.day,
    required this.minutes,
    required this.maxMinutes,
    required this.highlight,
    required this.theme,
  });

  final int day;
  final int minutes;
  final int maxMinutes;
  final bool highlight;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final intensity = minutes / maxMinutes;
    return SizedBox(
      width: 36,
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  minutes == 0
                      ? theme.chip
                      : Color.lerp(theme.chip, theme.accent, intensity),
              border:
                  highlight ? Border.all(color: theme.gold, width: 2) : null,
              boxShadow:
                  highlight
                      ? [
                        BoxShadow(
                          color: theme.gold.withValues(alpha: 0.45),
                          blurRadius: 8,
                        ),
                      ]
                      : null,
            ),
            child: Text(
              '$day',
              style: TextStyle(
                color: intensity > 0.55 ? Colors.white : theme.ink,
                fontWeight: FontWeight.w700,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthMilestones extends StatelessWidget {
  const _MonthMilestones({required this.stats, required this.theme});

  final RecapStats stats;
  final RecapMonthTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        if (stats.firstKiranIndex != null)
          _KiranMilestoneRow(
            theme: theme,
            icon: Icons.flag,
            color: theme.accent,
            label: l10n.recap_first_kiran_month,
            value: _kiranTitle(stats.firstPartNumber, stats.firstKiranIndex),
          ),
        if (stats.lastKiranIndex != null)
          _KiranMilestoneRow(
            theme: theme,
            icon: Icons.auto_stories,
            color: theme.deep,
            label: l10n.recap_last_kiran_month,
            value: _kiranTitle(stats.lastPartNumber, stats.lastKiranIndex),
          ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 18,
          children: [
            _MilestoneOrb(
              theme: theme,
              icon: Icons.quiz,
              color: theme.accent,
              label: l10n.recap_daily_quiz_days,
              value: '${stats.dailyQuizDays}',
            ),
            _MilestoneOrb(
              theme: theme,
              icon: Icons.emoji_events,
              color: const Color(0xFFB8860B),
              label: l10n.recap_kiran_quizzes,
              value: '${stats.kiranQuizzesCompleted}',
            ),
            _MilestoneOrb(
              theme: theme,
              icon: Icons.format_quote,
              color: theme.deep,
              label: l10n.recap_suvichars,
              value: '${stats.suvicharsSaved}',
            ),
          ],
        ),
      ],
    );
  }
}

class _KiranMilestoneRow extends StatelessWidget {
  const _KiranMilestoneRow({
    required this.theme,
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final RecapMonthTheme theme;
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: theme.ink.withValues(alpha: 0.7),
                    fontSize: 12,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: theme.ink,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MilestoneOrb extends StatelessWidget {
  const _MilestoneOrb({
    required this.theme,
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final RecapMonthTheme theme;
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 108,
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.ink, fontWeight: FontWeight.w800),
          ),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: theme.ink.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowChip extends StatelessWidget {
  const _GlowChip({
    required this.theme,
    required this.icon,
    required this.label,
  });

  final RecapMonthTheme theme;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: theme.chip,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.deep),
          const SizedBox(width: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 220),
            child: Text(
              label,
              style: TextStyle(color: theme.ink, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

KiranInfo _kiranInfo(RecapKiranStat kiran) {
  return KiranListService().getKiranInfo(kiran.partNumber, kiran.kiranIndex);
}

String _kiranTitle(int? part, int? index) {
  if (part == null || index == null) return '';
  final info = KiranListService().getKiranInfo(part, index);
  if (info.title.isEmpty) return '$index';
  return '${info.number} ${info.title}'.trim();
}

String _styleTitle(AppLocalizations l10n, String? category) {
  return switch (category) {
    'Morning Reading' => l10n.recap_style_morning,
    'Afternoon Reading' => l10n.recap_style_afternoon,
    'Evening Reading' => l10n.recap_style_evening,
    'Night Reading' => l10n.recap_style_night,
    _ => l10n.recap_style_title,
  };
}

IconData _styleIcon(String? category) {
  return switch (category) {
    'Morning Reading' => Icons.wb_twilight,
    'Afternoon Reading' => Icons.wb_sunny,
    'Evening Reading' => Icons.nights_stay_outlined,
    'Night Reading' => Icons.nightlight_round,
    _ => Icons.auto_stories,
  };
}

Color _partColor(int part, RecapMonthTheme theme) {
  final colors = [
    theme.accent,
    theme.deep,
    const Color(0xFFB8860B),
    const Color(0xFF3D7EA6),
    const Color(0xFF7A4EA3),
  ];
  return colors[(part - 1) % colors.length];
}
