import 'package:flutter/foundation.dart';
import 'package:saxatsavita_flutter/helpers/firebase_integration_helper.dart';
import 'package:saxatsavita_flutter/helpers/reading_plan_schedule.dart';
import 'package:saxatsavita_flutter/models/daily_quiz_model.dart';
import 'package:saxatsavita_flutter/models/kiran_quiz_model.dart';
import 'package:saxatsavita_flutter/models/reading_history_model.dart';
import 'package:saxatsavita_flutter/models/reading_plan_model.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';
import 'package:saxatsavita_flutter/models/saved_suvichar.dart';
import 'package:saxatsavita_flutter/services/daily_quiz_service.dart';
import 'package:saxatsavita_flutter/services/kiran_quiz_service.dart';
import 'package:saxatsavita_flutter/services/reading_history_service.dart';
import 'package:saxatsavita_flutter/services/reading_plan_service.dart';
import 'package:saxatsavita_flutter/services/saved_suvichar_service.dart';
import 'package:saxatsavita_flutter/services/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RecapService {
  static final RecapService _instance = RecapService._internal();
  factory RecapService() => _instance;
  RecapService._internal();

  Future<void> ensureDataLoaded() async {
    try {
      await Utils.loadReadingHistoryFromFirebase();
    } catch (e) {
      debugPrint('Recap reading history load failed: $e');
    }
    try {
      await DailyQuizService().allResults();
    } catch (e) {
      debugPrint('Recap daily quiz load failed: $e');
    }
    try {
      await KiranQuizService().allResults();
    } catch (e) {
      debugPrint('Recap kiran quiz load failed: $e');
    }
    try {
      await ReadingPlanService().loadReadingPlans();
      if (ReadingPlanService().readingPlans.isEmpty) {
        await FirebaseIntegrationHelper().loadDataFromFirebase();
      }
    } catch (e) {
      debugPrint('Recap reading plan load failed: $e');
    }
    try {
      await SavedSuvicharService().load();
    } catch (e) {
      debugPrint('Recap suvichar load failed: $e');
    }
  }

  Future<RecapStats> load(RecapPeriod period) async {
    await ensureDataLoaded();
    final history = await ReadingHistoryService.loadReadingHistory();
    final dailyQuiz = await DailyQuizService().allResults();
    final kiranQuiz = await KiranQuizService().allResults();
    final plans = ReadingPlanService().readingPlans;
    final suvichars = await SavedSuvicharService().load();
    return aggregate(
      period: period,
      history: history,
      dailyQuizResults: dailyQuiz,
      kiranQuizResults: kiranQuiz,
      plans: plans,
      suvichars: suvichars,
    );
  }

  static RecapStats aggregate({
    required RecapPeriod period,
    required List<ReadingHistory> history,
    required List<DailyQuizResult> dailyQuizResults,
    required List<KiranQuizResult> kiranQuizResults,
    required List<ReadingPlan> plans,
    required List<SavedSuvichar> suvichars,
    DateTime? now,
  }) {
    final sessions =
        history.where((item) => period.contains(item.createdAt)).toList();
    final totalSeconds = sessions.fold<int>(
      0,
      (sum, item) => sum + item.durationSeconds,
    );
    final uniqueKirans =
        sessions.map((item) => '${item.partNumber}_${item.kiranIndex}').toSet();
    final days = <DateTime>{
      for (final item in sessions)
        DateTime(item.createdAt.year, item.createdAt.month, item.createdAt.day),
    };

    final dailyMinutes = <DateTime, int>{};
    var cursor = period.start;
    final lastDay = period.endExclusive.subtract(const Duration(days: 1));
    final today = now ?? DateTime.now();
    final cutoff = DateTime(today.year, today.month, today.day);
    final chartEnd = lastDay.isAfter(cutoff) ? cutoff : lastDay;
    while (!cursor.isAfter(chartEnd)) {
      dailyMinutes[cursor] = 0;
      cursor = DateTime(cursor.year, cursor.month, cursor.day + 1);
    }
    for (final item in sessions) {
      final day = DateTime(
        item.createdAt.year,
        item.createdAt.month,
        item.createdAt.day,
      );
      dailyMinutes[day] =
          (dailyMinutes[day] ?? 0) + (item.durationSeconds ~/ 60);
    }

    final kiranCounts = <String, int>{};
    final kiranSeconds = <String, int>{};
    final partCounts = <int, int>{};
    final categoryCounts = <String, int>{};
    final weekdayCounts = <int, int>{};
    final monthMinutes = <int, int>{};
    for (final item in sessions) {
      final kiranKey = '${item.partNumber}_${item.kiranIndex}';
      kiranCounts[kiranKey] = (kiranCounts[kiranKey] ?? 0) + 1;
      kiranSeconds[kiranKey] =
          (kiranSeconds[kiranKey] ?? 0) + item.durationSeconds;
      partCounts[item.partNumber] = (partCounts[item.partNumber] ?? 0) + 1;
      weekdayCounts[item.createdAt.weekday] =
          (weekdayCounts[item.createdAt.weekday] ?? 0) + 1;
      monthMinutes[item.createdAt.month] =
          (monthMinutes[item.createdAt.month] ?? 0) +
          (item.durationSeconds ~/ 60);
      if (item.category.isNotEmpty) {
        categoryCounts[item.category] =
            (categoryCounts[item.category] ?? 0) + 1;
      }
    }

    final rankedKirans =
        kiranCounts.entries.toList()..sort((a, b) {
          final byCount = b.value.compareTo(a.value);
          if (byCount != 0) return byCount;
          return (kiranSeconds[b.key] ?? 0).compareTo(kiranSeconds[a.key] ?? 0);
        });
    final topKirans = [
      for (final entry in rankedKirans.take(3))
        RecapKiranStat(
          partNumber: int.tryParse(entry.key.split('_').first) ?? 1,
          kiranIndex: int.tryParse(entry.key.split('_').last) ?? 1,
          sessions: entry.value,
          seconds: kiranSeconds[entry.key] ?? 0,
        ),
    ];

    int? bestMonth;
    var bestMonthMinutes = 0;
    monthMinutes.forEach((month, minutes) {
      if (minutes > bestMonthMinutes) {
        bestMonth = month;
        bestMonthMinutes = minutes;
      }
    });

    int? favoriteWeekday;
    var favoriteWeekdayCount = 0;
    weekdayCounts.forEach((weekday, count) {
      if (count > favoriteWeekdayCount) {
        favoriteWeekday = weekday;
        favoriteWeekdayCount = count;
      }
    });

    final chronological = [...sessions]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final firstSession = chronological.isEmpty ? null : chronological.first;
    final lastSession = chronological.isEmpty ? null : chronological.last;

    String? topKiranKey;
    var topKiranCount = 0;
    kiranCounts.forEach((key, count) {
      if (count > topKiranCount) {
        topKiranKey = key;
        topKiranCount = count;
      }
    });
    int? mostReadPart;
    int? mostReadKiran;
    final resolvedTopKiran = topKiranKey;
    if (resolvedTopKiran != null) {
      final parts = resolvedTopKiran.split('_');
      mostReadPart = int.tryParse(parts[0]);
      mostReadKiran = int.tryParse(parts[1]);
    }

    int? topPart;
    var topPartSessions = 0;
    partCounts.forEach((part, count) {
      if (count > topPartSessions) {
        topPart = part;
        topPartSessions = count;
      }
    });

    String? topCategory;
    var topCategoryCount = 0;
    categoryCounts.forEach((category, count) {
      if (count > topCategoryCount) {
        topCategory = category;
        topCategoryCount = count;
      }
    });

    final dailyInPeriod =
        dailyQuizResults.where((result) {
          final date = DailyQuizService.parseDateKey(result.dateKey);
          if (date != null) return period.contains(date);
          return period.contains(result.completedAt);
        }).toList();
    final dailyScoreSum = dailyInPeriod.fold<int>(
      0,
      (sum, item) => sum + item.score,
    );
    final dailyTotalSum = dailyInPeriod.fold<int>(
      0,
      (sum, item) => sum + item.total,
    );
    final dailyPoints = dailyInPeriod.fold<int>(
      0,
      (sum, item) => sum + item.pointsAwarded,
    );

    final kiranInPeriod =
        kiranQuizResults
            .where((result) => period.contains(result.completedAt))
            .toList();
    final kiranPoints = kiranInPeriod.fold<int>(
      0,
      (sum, item) => sum + item.pointsAwarded,
    );

    final suvicharCount =
        suvichars.where((item) => period.contains(item.createdAt)).length;

    var planGoalDays = 0;
    var hasPlanActivity = false;
    var day = period.start;
    while (day.isBefore(period.endExclusive) && !day.isAfter(cutoff)) {
      var dayMet = false;
      for (final plan in plans) {
        if (day.isBefore(ReadingPlanSchedule.dateOnly(plan.startDate))) {
          continue;
        }
        if (plan.endDate != null &&
            day.isAfter(ReadingPlanSchedule.dateOnly(plan.endDate!))) {
          continue;
        }
        final key = DailyQuizService.dateKey(day);
        final daySeconds = plan.dailyProgress[key] ?? 0;
        final dayKirans = plan.dailyKirans[key] ?? const <int>[];
        if (daySeconds > 0 || dayKirans.isNotEmpty) {
          hasPlanActivity = true;
        }
        final goalMet =
            plan.hasStartKiran
                ? plan.assignmentOn(day).goalMet
                : daySeconds >= plan.targetSeconds &&
                    dayKirans.length >= plan.targetKirans;
        if (goalMet) dayMet = true;
      }
      if (dayMet) planGoalDays += 1;
      day = DateTime(day.year, day.month, day.day + 1);
    }

    return RecapStats(
      period: period,
      sessions: sessions.length,
      totalSeconds: totalSeconds,
      uniqueKirans: uniqueKirans.length,
      daysRead: days.length,
      longestStreak: _longestStreak(days),
      dailyMinutes: dailyMinutes,
      mostReadKiranIndex: mostReadKiran,
      mostReadPartNumber: mostReadPart,
      mostReadCount: topKiranCount,
      topPartNumber: topPart,
      topPartSessions: topPartSessions,
      topCategory: topCategory,
      dailyQuizDays: dailyInPeriod.length,
      dailyQuizAverageScore:
          dailyInPeriod.isEmpty ? 0 : dailyScoreSum / dailyInPeriod.length,
      dailyQuizAverageTotal:
          dailyInPeriod.isEmpty ? 0 : dailyTotalSum / dailyInPeriod.length,
      dailyQuizPoints: dailyPoints,
      dailyQuizBestStreak: _longestDateKeyStreak(
        dailyInPeriod.map((item) => item.dateKey).toSet(),
      ),
      kiranQuizzesCompleted: kiranInPeriod.length,
      kiranQuizPoints: kiranPoints,
      planGoalDays: planGoalDays,
      hasPlanActivity: hasPlanActivity,
      suvicharsSaved: suvicharCount,
      topKirans: topKirans,
      partSessions: partCounts,
      categorySessions: categoryCounts,
      bestMonth: bestMonth,
      bestMonthMinutes: bestMonthMinutes,
      favoriteWeekday: favoriteWeekday,
      firstPartNumber: firstSession?.partNumber,
      firstKiranIndex: firstSession?.kiranIndex,
      lastPartNumber: lastSession?.partNumber,
      lastKiranIndex: lastSession?.kiranIndex,
    );
  }

  Future<List<int>> availableYears() async {
    await ensureDataLoaded();
    final years = <int>{DateTime.now().year};
    final history = await ReadingHistoryService.loadReadingHistory();
    for (final item in history) {
      years.add(item.createdAt.year);
    }
    for (final item in await DailyQuizService().allResults()) {
      years.add(item.completedAt.year);
    }
    for (final item in await KiranQuizService().allResults()) {
      years.add(item.completedAt.year);
    }
    final sorted = years.toList()..sort();
    return sorted;
  }

  Future<bool> hasUnseenReadyRecap() async {
    final ready = await readyUnseenPeriod();
    return ready != null;
  }

  Future<RecapPeriod?> readyUnseenPeriod() async {
    final now = DateTime.now();
    if (now.month == 1) {
      final yearPeriod = RecapPeriod.year(year: now.year - 1);
      if (!await isSeen(yearPeriod)) {
        final stats = await load(yearPeriod);
        if (stats.hasShareableActivity) return yearPeriod;
      }
    }
    final previousMonth = RecapPeriod.currentMonth(now).previous;
    if (!await isSeen(previousMonth)) {
      final stats = await load(previousMonth);
      if (stats.hasShareableActivity) return previousMonth;
    }
    return null;
  }

  Future<bool> isSeen(RecapPeriod period) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(period.seenKey) ?? false;
  }

  Future<void> markSeen(RecapPeriod period) async {
    if (!period.isComplete) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(period.seenKey, true);
  }

  static int _longestStreak(Set<DateTime> days) {
    if (days.isEmpty) return 0;
    final sorted = days.toList()..sort();
    var longest = 1;
    var current = 1;
    for (var i = 1; i < sorted.length; i++) {
      final gap = sorted[i].difference(sorted[i - 1]).inDays;
      if (gap == 1) {
        current += 1;
        if (current > longest) longest = current;
      } else if (gap > 1) {
        current = 1;
      }
    }
    return longest;
  }

  static int _longestDateKeyStreak(Set<String> keys) {
    final days = <DateTime>{
      for (final key in keys)
        if (DailyQuizService.parseDateKey(key) case final date?) date,
    };
    return _longestStreak(days);
  }
}
