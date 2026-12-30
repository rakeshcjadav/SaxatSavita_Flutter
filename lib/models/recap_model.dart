enum RecapPeriodKind { month, year }

class RecapPeriod {
  const RecapPeriod.month({required this.year, required this.month})
    : kind = RecapPeriodKind.month;

  const RecapPeriod.year({required this.year})
    : kind = RecapPeriodKind.year,
      month = null;

  final RecapPeriodKind kind;
  final int year;
  final int? month;

  bool get isMonth => kind == RecapPeriodKind.month;

  DateTime get start =>
      isMonth ? DateTime(year, month!, 1) : DateTime(year, 1, 1);

  DateTime get endExclusive =>
      isMonth ? DateTime(year, month! + 1, 1) : DateTime(year + 1, 1, 1);

  bool contains(DateTime date) {
    final local = DateTime(date.year, date.month, date.day);
    return !local.isBefore(start) && local.isBefore(endExclusive);
  }

  bool get isComplete {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return !endExclusive.isAfter(today);
  }

  String get seenKey =>
      isMonth
          ? 'recap_seen_month_$year-${month!.toString().padLeft(2, '0')}'
          : 'recap_seen_year_$year';

  String get payload =>
      isMonth
          ? 'recap_month:$year-${month!.toString().padLeft(2, '0')}'
          : 'recap_year:$year';

  RecapPeriod get previous {
    if (isMonth) {
      final previousMonth = DateTime(year, month! - 1, 1);
      return RecapPeriod.month(
        year: previousMonth.year,
        month: previousMonth.month,
      );
    }
    return RecapPeriod.year(year: year - 1);
  }

  static RecapPeriod currentMonth([DateTime? now]) {
    final date = now ?? DateTime.now();
    return RecapPeriod.month(year: date.year, month: date.month);
  }

  static RecapPeriod currentYear([DateTime? now]) {
    final date = now ?? DateTime.now();
    return RecapPeriod.year(year: date.year);
  }

  static RecapPeriod defaultMonth([DateTime? now]) => currentMonth(now);

  static RecapPeriod defaultYear([DateTime? now]) {
    final date = now ?? DateTime.now();
    if (date.month == 1) {
      return RecapPeriod.year(year: date.year - 1);
    }
    return currentYear(date);
  }

  static RecapPeriod? fromPayload(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    if (payload.startsWith('recap_month:')) {
      final parts = payload.substring('recap_month:'.length).split('-');
      if (parts.length != 2) return null;
      final year = int.tryParse(parts[0]);
      final month = int.tryParse(parts[1]);
      if (year == null || month == null || month < 1 || month > 12) {
        return null;
      }
      return RecapPeriod.month(year: year, month: month);
    }
    if (payload.startsWith('recap_year:')) {
      final year = int.tryParse(payload.substring('recap_year:'.length));
      if (year == null) return null;
      return RecapPeriod.year(year: year);
    }
    return null;
  }

  @override
  bool operator ==(Object other) {
    return other is RecapPeriod &&
        other.kind == kind &&
        other.year == year &&
        other.month == month;
  }

  @override
  int get hashCode => Object.hash(kind, year, month);
}

class RecapLaunchArgs {
  const RecapLaunchArgs({required this.period});

  final RecapPeriod period;

  static RecapLaunchArgs? fromPayload(String? payload) {
    final period = RecapPeriod.fromPayload(payload);
    if (period == null) return null;
    return RecapLaunchArgs(period: period);
  }
}

class RecapKiranStat {
  const RecapKiranStat({
    required this.partNumber,
    required this.kiranIndex,
    required this.sessions,
    required this.seconds,
  });

  final int partNumber;
  final int kiranIndex;
  final int sessions;
  final int seconds;
}

class RecapStats {
  const RecapStats({
    required this.period,
    required this.sessions,
    required this.totalSeconds,
    required this.uniqueKirans,
    required this.daysRead,
    required this.longestStreak,
    required this.dailyMinutes,
    this.mostReadKiranIndex,
    this.mostReadPartNumber,
    this.mostReadCount = 0,
    this.topPartNumber,
    this.topPartSessions = 0,
    this.topCategory,
    this.dailyQuizDays = 0,
    this.dailyQuizAverageScore = 0,
    this.dailyQuizAverageTotal = 0,
    this.dailyQuizPoints = 0,
    this.dailyQuizBestStreak = 0,
    this.kiranQuizzesCompleted = 0,
    this.kiranQuizPoints = 0,
    this.planGoalDays = 0,
    this.hasPlanActivity = false,
    this.suvicharsSaved = 0,
    this.topKirans = const [],
    this.partSessions = const {},
    this.categorySessions = const {},
    this.bestMonth,
    this.bestMonthMinutes = 0,
    this.favoriteWeekday,
    this.firstPartNumber,
    this.firstKiranIndex,
    this.lastPartNumber,
    this.lastKiranIndex,
  });

  final RecapPeriod period;
  final int sessions;
  final int totalSeconds;
  final int uniqueKirans;
  final int daysRead;
  final int longestStreak;
  final Map<DateTime, int> dailyMinutes;
  final int? mostReadKiranIndex;
  final int? mostReadPartNumber;
  final int mostReadCount;
  final int? topPartNumber;
  final int topPartSessions;
  final String? topCategory;
  final int dailyQuizDays;
  final double dailyQuizAverageScore;
  final double dailyQuizAverageTotal;
  final int dailyQuizPoints;
  final int dailyQuizBestStreak;
  final int kiranQuizzesCompleted;
  final int kiranQuizPoints;
  final int planGoalDays;
  final bool hasPlanActivity;
  final int suvicharsSaved;
  final List<RecapKiranStat> topKirans;
  final Map<int, int> partSessions;
  final Map<String, int> categorySessions;
  final int? bestMonth;
  final int bestMonthMinutes;
  final int? favoriteWeekday;
  final int? firstPartNumber;
  final int? firstKiranIndex;
  final int? lastPartNumber;
  final int? lastKiranIndex;

  int get totalMinutes => totalSeconds ~/ 60;

  int get averageSessionMinutes =>
      sessions == 0 ? 0 : (totalSeconds / sessions / 60).round();

  int get partsExplored => partSessions.length;

  bool get isEmpty =>
      sessions == 0 &&
      dailyQuizDays == 0 &&
      kiranQuizzesCompleted == 0 &&
      suvicharsSaved == 0 &&
      planGoalDays == 0;

  bool get hasShareableActivity =>
      sessions > 0 || dailyQuizDays > 0 || kiranQuizzesCompleted > 0;
}
