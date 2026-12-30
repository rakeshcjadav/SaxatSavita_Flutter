import 'package:flutter/material.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';

class RecapShareCard extends StatelessWidget {
  const RecapShareCard({
    super.key,
    required this.stats,
    required this.periodTitle,
    this.highlight,
  });

  final RecapStats stats;
  final String periodTitle;
  final String? highlight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: 360,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFB8572A), Color(0xFFE08A4F)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.sakshatSavita,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            periodTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _ShareStat(label: l10n.recap_share_kirans(stats.uniqueKirans)),
              _ShareStat(label: l10n.recap_share_minutes(stats.totalMinutes)),
              _ShareStat(label: l10n.recap_share_streak(stats.longestStreak)),
              _ShareStat(
                label: l10n.recap_share_quiz_days(stats.dailyQuizDays),
              ),
            ],
          ),
          if (highlight != null && highlight!.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              highlight!,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
          ],
        ],
      ),
    );
  }
}

class _ShareStat extends StatelessWidget {
  const _ShareStat({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
