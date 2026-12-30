import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';
import 'package:saxatsavita_flutter/models/kiraninfo_model.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';
import 'package:saxatsavita_flutter/services/kiranlistservice.dart';

const _yearInk = Color(0xFF4A1C12);
const _yearSaffron = Color(0xFFE07A3D);
const _yearMaroon = Color(0xFF8C2F1B);
const _yearGold = Color(0xFFF2C14E);

class RecapYearStory extends StatelessWidget {
  const RecapYearStory({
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RepaintBoundary(
          key: shareKey,
          child: RecapYearSharePoster(stats: stats, periodTitle: periodTitle),
        ),
        const SizedBox(height: 28),
        _ReadingStyleMoment(stats: stats),
        const SizedBox(height: 28),
        if (stats.topKirans.isNotEmpty) ...[
          _FeaturedKiranMoment(stats: stats),
          const SizedBox(height: 28),
          _TopKiransMoment(stats: stats),
          const SizedBox(height: 28),
        ],
        _PartsJourney(stats: stats),
        const SizedBox(height: 28),
        _MonthJourney(stats: stats),
        const SizedBox(height: 28),
        _YearMilestones(stats: stats),
        const SizedBox(height: 16),
        Text(
          l10n.recap_share_text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: _yearMaroon.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class RecapYearSharePoster extends StatelessWidget {
  const RecapYearSharePoster({
    super.key,
    required this.stats,
    required this.periodTitle,
  });

  final RecapStats stats;
  final String periodTitle;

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
              'assets/res/z_jogi_swami_tallest.jpg',
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.35),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF3A120C).withValues(alpha: 0.55),
                    const Color(0xFF7A2416).withValues(alpha: 0.72),
                    const Color(0xFF2A0E0A).withValues(alpha: 0.92),
                  ],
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
                        border: Border.all(color: _yearGold, width: 3),
                        image: const DecorationImage(
                          image: AssetImage(
                            'assets/res/z_jogi_swami_avatar.png',
                          ),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _yearGold.withValues(alpha: 0.35),
                            blurRadius: 16,
                          ),
                        ],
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
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              height: 1.05,
                            ),
                          ),
                          Text(
                            l10n.recap_year_hero_title,
                            style: const TextStyle(
                              color: Color(0xFFFFE7C2),
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    _HeroOrb(
                      icon: Icons.auto_stories,
                      value: '${stats.uniqueKirans}',
                      label: l10n.recap_unique_kirans,
                    ),
                    _HeroOrb(
                      icon: Icons.schedule,
                      value: '${stats.totalMinutes}',
                      label: l10n.recap_minutes,
                    ),
                    _HeroOrb(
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
                  l10n.recap_style_explorer(stats.uniqueKirans),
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
                      color: _yearGold,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.recap_featured_kiran,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: _yearGold,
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
    required this.icon,
    required this.value,
    required this.label,
  });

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
                color: _yearGold.withValues(alpha: 0.9),
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: _yearGold, size: 18),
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
  const _ReadingStyleMoment({required this.stats});

  final RecapStats stats;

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
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD089), Color(0xFFE07A3D)],
            ),
            boxShadow: [
              BoxShadow(
                color: _yearSaffron.withValues(alpha: 0.35),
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
          style: const TextStyle(
            color: _yearSaffron,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _styleTitle(l10n, stats.topCategory),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _yearInk,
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
            color: _yearInk.withValues(alpha: 0.75),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _FeaturedKiranMoment extends StatelessWidget {
  const _FeaturedKiranMoment({required this.stats});

  final RecapStats stats;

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
          style: const TextStyle(
            color: _yearSaffron,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          info.title.isEmpty
              ? l10n.recap_part_label(top.partNumber)
              : '${info.number} ${info.title}'.trim(),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _yearInk,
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
              icon: Icons.menu_book,
              label: l10n.recap_part_label(top.partNumber),
            ),
            _GlowChip(
              icon: Icons.replay,
              label: l10n.recap_returned_times(top.sessions),
            ),
            if (info.placeLine.isNotEmpty)
              _GlowChip(
                icon: Icons.place,
                label: l10n.recap_kiran_place(info.placeLine),
              ),
            if (info.date.isNotEmpty)
              _GlowChip(icon: Icons.event, label: info.date),
          ],
        ),
      ],
    );
  }
}

class _TopKiransMoment extends StatelessWidget {
  const _TopKiransMoment({required this.stats});

  final RecapStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Text(
          l10n.recap_top_kirans,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _yearInk,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < stats.topKirans.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _KiranRankRow(rank: i + 1, kiran: stats.topKirans[i]),
          ),
      ],
    );
  }
}

class _KiranRankRow extends StatelessWidget {
  const _KiranRankRow({required this.rank, required this.kiran});

  final int rank;
  final RecapKiranStat kiran;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final info = _kiranInfo(kiran);
    final colors = [
      const Color(0xFFE0A100),
      const Color(0xFF8E99A8),
      const Color(0xFFC67B4A),
    ];
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                colors[(rank - 1).clamp(0, 2)],
                colors[(rank - 1).clamp(0, 2)].withValues(alpha: 0.75),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: colors[(rank - 1).clamp(0, 2)].withValues(alpha: 0.35),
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
                style: const TextStyle(
                  color: _yearInk,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                [
                  l10n.recap_part_label(kiran.partNumber),
                  l10n.recap_returned_times(kiran.sessions),
                  if (info.placeLine.isNotEmpty) info.placeLine,
                ].join(' · '),
                style: TextStyle(color: _yearInk.withValues(alpha: 0.7)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PartsJourney extends StatelessWidget {
  const _PartsJourney({required this.stats});

  final RecapStats stats;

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
          style: const TextStyle(
            color: _yearInk,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.recap_parts_explored(stats.partsExplored),
          style: TextStyle(color: _yearInk.withValues(alpha: 0.7)),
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
                color: _partColor(part),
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
  });

  final int part;
  final int sessions;
  final int maxSessions;
  final Color color;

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
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color, color.withValues(alpha: 0.72)],
            ),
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
          style: const TextStyle(fontSize: 11, color: _yearInk),
        ),
      ],
    );
  }
}

class _MonthJourney extends StatelessWidget {
  const _MonthJourney({required this.stats});

  final RecapStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final totals = List<int>.filled(12, 0);
    stats.dailyMinutes.forEach((day, minutes) {
      totals[day.month - 1] += minutes;
    });
    final maxMinutes = totals.fold<int>(
      1,
      (max, value) => value > max ? value : max,
    );
    return Column(
      children: [
        Text(
          l10n.recap_year_journey,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _yearInk,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (stats.bestMonth != null) ...[
          const SizedBox(height: 4),
          Text(
            '${l10n.recap_best_month}: ${DateFormat.MMMM(locale).format(DateTime(stats.period.year, stats.bestMonth!))}',
            style: TextStyle(color: _yearInk.withValues(alpha: 0.7)),
          ),
        ],
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 12,
          children: [
            for (var month = 1; month <= 12; month++)
              _MonthOrb(
                label: DateFormat.MMM(
                  locale,
                ).format(DateTime(stats.period.year, month)),
                minutes: totals[month - 1],
                maxMinutes: maxMinutes,
                highlight: stats.bestMonth == month,
              ),
          ],
        ),
      ],
    );
  }
}

class _MonthOrb extends StatelessWidget {
  const _MonthOrb({
    required this.label,
    required this.minutes,
    required this.maxMinutes,
    required this.highlight,
  });

  final String label;
  final int minutes;
  final int maxMinutes;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final intensity = minutes / maxMinutes;
    final size = 48.0 + (20.0 * intensity);
    return SizedBox(
      width: 68,
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors:
                    highlight
                        ? const [Color(0xFFE07A3D), Color(0xFFF2C14E)]
                        : [
                          Color.lerp(
                            const Color(0xFFFFE0C2),
                            const Color(0xFFC4532A),
                            intensity,
                          )!,
                          Color.lerp(
                            const Color(0xFFFFF1DE),
                            const Color(0xFFE07A3D),
                            intensity,
                          )!,
                        ],
              ),
              boxShadow:
                  highlight
                      ? [
                        BoxShadow(
                          color: _yearGold.withValues(alpha: 0.45),
                          blurRadius: 12,
                        ),
                      ]
                      : null,
            ),
            child: Text(
              minutes == 0 ? '·' : '$minutes',
              style: TextStyle(
                color: intensity > 0.45 || highlight ? Colors.white : _yearInk,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 11, color: _yearInk)),
        ],
      ),
    );
  }
}

class _YearMilestones extends StatelessWidget {
  const _YearMilestones({required this.stats});

  final RecapStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        if (stats.firstKiranIndex != null)
          _KiranMilestoneRow(
            icon: Icons.flag,
            color: const Color(0xFF3D7EA6),
            label: l10n.recap_first_kiran,
            value: _kiranTitle(stats.firstPartNumber, stats.firstKiranIndex),
          ),
        if (stats.lastKiranIndex != null)
          _KiranMilestoneRow(
            icon: Icons.auto_stories,
            color: const Color(0xFF7A4EA3),
            label: l10n.recap_last_kiran,
            value: _kiranTitle(stats.lastPartNumber, stats.lastKiranIndex),
          ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 18,
          children: [
            _MilestoneOrb(
              icon: Icons.quiz,
              color: const Color(0xFF3E8E5A),
              label: l10n.recap_daily_quiz_days,
              value: '${stats.dailyQuizDays}',
            ),
            _MilestoneOrb(
              icon: Icons.emoji_events,
              color: const Color(0xFFB8860B),
              label: l10n.recap_kiran_quizzes,
              value: '${stats.kiranQuizzesCompleted}',
            ),
            _MilestoneOrb(
              icon: Icons.format_quote,
              color: const Color(0xFFC4536A),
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
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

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
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.32),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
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
                    color: _yearInk.withValues(alpha: 0.7),
                    fontSize: 12,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: _yearInk,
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
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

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
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.32),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _yearInk,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _yearInk.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowChip extends StatelessWidget {
  const _GlowChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE8C8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: _yearMaroon),
          const SizedBox(width: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 220),
            child: Text(
              label,
              style: const TextStyle(
                color: _yearInk,
                fontWeight: FontWeight.w600,
              ),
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

Color _partColor(int part) {
  const colors = [
    Color(0xFF3D7EA6),
    Color(0xFF7A4EA3),
    Color(0xFF3E8E5A),
    Color(0xFFB8860B),
    Color(0xFFC4536A),
  ];
  return colors[(part - 1) % colors.length];
}
