import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:saxatsavita_flutter/models/daily_quiz_model.dart';
import 'package:saxatsavita_flutter/quiz/daily_quiz_question_selection.dart';
import 'package:saxatsavita_flutter/services/firebase_sync_service.dart';
import 'package:saxatsavita_flutter/services/remote_config_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DailyQuizService {
  static final DailyQuizService _instance = DailyQuizService._internal();
  factory DailyQuizService() => _instance;
  DailyQuizService._internal();

  static const assetPath =
      'assets/book/saxatsavita/quizzes/daily_quiz_bank.json';
  static const defaultReminderHour = 8;
  static const defaultReminderMinute = 0;
  static const scoredQuestionCount = 5;
  static const _resultsPref = 'daily_quiz_results';
  static const _syncedPref = 'daily_quiz_results_synced';
  static const _cursorPref = 'daily_quiz_results_sync_ms';
  static const _bankPref = 'daily_quiz_bank_remote';
  static const _reminderEnabledPref = 'daily_quiz_reminder_enabled';
  static const _reminderHourPref = 'daily_quiz_reminder_hour';
  static const _reminderMinutePref = 'daily_quiz_reminder_minute';
  static const _fetchTimeout = Duration(seconds: 4);

  DailyQuizBank? _bank;
  List<DailyQuizResult>? _results;
  DailyQuizPack? _datedPackCache;
  String? _datedPackCacheKey;
  Future<void>? _bankLoad;
  Future<void>? _resultsLoad;

  /// Bumped when local/remote daily-quiz results change so UI can hide today's CTA.
  final ValueNotifier<int> resultsRevision = ValueNotifier(0);

  bool get isEnabled => RemoteConfigService().enableDailyQuiz;

  void clearMemory() {
    _bank = null;
    _results = null;
    _datedPackCache = null;
    _datedPackCacheKey = null;
    _bankLoad = null;
    _resultsLoad = null;
  }

  static String dateKey([DateTime? date]) {
    final local = date ?? DateTime.now();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static DateTime dateOnly([DateTime? date]) {
    final local = date ?? DateTime.now();
    return DateTime(local.year, local.month, local.day);
  }

  /// Monday of the local calendar week that contains [date].
  static DateTime startOfWeek([DateTime? date]) {
    final local = dateOnly(date);
    return DateTime(
      local.year,
      local.month,
      local.day - (local.weekday - DateTime.monday),
    );
  }

  static DateTime? parseDateKey(String key) {
    final parts = key.split('-');
    if (parts.length != 3) return null;
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final day = int.tryParse(parts[2]);
    if (year == null || month == null || day == null) return null;
    return DateTime(year, month, day);
  }

  /// Local Monday–Sunday date keys for the week containing [date].
  static List<String> dateKeysForWeek([DateTime? date]) {
    final start = startOfWeek(date);
    return List.generate(7, (i) {
      return dateKey(DateTime(start.year, start.month, start.day + i));
    });
  }

  /// Local date keys for the calendar month containing [date].
  static List<String> dateKeysForMonth([DateTime? date]) {
    final local = dateOnly(date);
    final daysInMonth = DateTime(local.year, local.month + 1, 0).day;
    return List.generate(daysInMonth, (i) {
      return dateKey(DateTime(local.year, local.month, i + 1));
    });
  }

  /// Local date keys for the calendar year containing [date].
  static List<String> dateKeysForYear([DateTime? date]) {
    final local = dateOnly(date);
    final start = DateTime(local.year, 1, 1);
    final days = DateTime(local.year + 1, 1, 1).difference(start).inDays;
    return List.generate(days, (i) => dateKey(start.add(Duration(days: i))));
  }

  /// Drops keys that fall after [today] (defaults to the local calendar day).
  static List<String> dateKeysThroughToday(
    List<String> keys, [
    DateTime? today,
  ]) {
    final cutoff = dateOnly(today);
    return [
      for (final key in keys)
        if (parseDateKey(key) case final parsed?)
          if (!parsed.isAfter(cutoff)) key,
    ];
  }

  void clearMemoryCache() {
    _bank = null;
    _results = null;
    _datedPackCache = null;
    _datedPackCacheKey = null;
    _bankLoad = null;
    _resultsLoad = null;
  }

  int pointsForScore({required int score, required int total}) {
    final config = RemoteConfigService();
    var points = config.quizPointsPerCorrect * score;
    if (total > 0 && score == total) {
      points += config.quizPerfectBonus;
    }
    return points;
  }

  Future<DailyQuizPack?> packForToday() => packForDate(dateOnly());

  Future<DailyQuizPack?> packForDate(DateTime date) async {
    if (!isEnabled) return null;
    await _ensureBank();
    final key = dateKey(date);
    final remote = await _fetchDatedPack(key);
    final packs = _bank?.packs ?? const <DailyQuizPack>[];
    final DailyQuizPack? base;
    if (remote != null) {
      base = remote;
    } else if (packs.isEmpty) {
      return null;
    } else {
      final days = dateOnly(date).difference(DateTime(1970, 1, 1)).inDays;
      base = packs[days.abs() % packs.length];
    }
    // Dated packs reuse paraphrases of one teaching as separate choices.
    // Keep the question when three distinct wrong answers exist; otherwise
    // skip it and fill from the rotation bank.
    final selected = DailyQuizQuestionSelection.select(
      preferred: base.questions,
      alternates: [
        for (final pack in packs)
          if (pack.id != base.id) ...pack.questions,
      ],
      count: scoredQuestionCount,
    );
    if (selected.isEmpty) return null;
    if (selected.length == base.questions.length &&
        _sameQuestionList(selected, base.questions)) {
      return base;
    }
    return DailyQuizPack(id: base.id, questions: selected);
  }

  static bool _sameQuestionList(
    List<DailyQuizQuestion> left,
    List<DailyQuizQuestion> right,
  ) {
    if (left.length != right.length) return false;
    for (var i = 0; i < left.length; i++) {
      if (!identical(left[i], right[i])) return false;
    }
    return true;
  }

  Future<DailyQuizResult?> resultForToday() => resultFor(dateKey());

  Future<DailyQuizResult?> resultFor(String key) async {
    await _ensureResults();
    for (final result in _results ?? const <DailyQuizResult>[]) {
      if (result.dateKey == key) return result;
    }
    return null;
  }

  Future<List<DailyQuizResult>> allResults() async {
    await _ensureResults();
    return List<DailyQuizResult>.from(_results ?? const <DailyQuizResult>[]);
  }

  Future<int> currentStreak() async {
    await _ensureResults();
    final completed =
        (_results ?? const <DailyQuizResult>[])
            .map((item) => item.dateKey)
            .toSet();
    if (completed.isEmpty) return 0;

    var cursor = dateOnly();
    if (!completed.contains(dateKey(cursor))) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var streak = 0;
    while (completed.contains(dateKey(cursor))) {
      streak += 1;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  Future<DailyQuizResult> submitAttempt({
    required DailyQuizPack pack,
    required int score,
    required List<int> answers,
    DateTime? date,
  }) async {
    final key = dateKey(date);
    await _ensureResults();
    final existing = await resultFor(key);
    if (existing != null) return existing;

    final questions = pack.scoredQuestions;
    final result = DailyQuizResult(
      dateKey: key,
      packId: pack.id,
      score: score,
      total: questions.length,
      completedAt: DateTime.now(),
      pointsAwarded: pointsForScore(score: score, total: questions.length),
      answers: answers,
      questionIds: questions.map((item) => item.id).toList(),
    );

    final results = List<DailyQuizResult>.from(_results ?? const []);
    results.add(result);
    _results = results;
    await _persistResults();
    await _syncResult(result);
    _notifyResultsChanged();
    return result;
  }

  Future<void> mergeRemoteResults(List<DailyQuizResult> remote) async {
    await _ensureResults();
    final merged = <String, DailyQuizResult>{
      for (final result in _results ?? const <DailyQuizResult>[])
        result.docId: result,
    };
    for (final result in remote) {
      if (result.dateKey.isEmpty) continue;
      final local = merged[result.docId];
      if (local == null || result.completedAt.isAfter(local.completedAt)) {
        merged[result.docId] = result;
      }
    }
    _results = merged.values.toList();
    await _persistResults();
    await _rememberSynced(remote);
    _notifyResultsChanged();
  }

  Future<List<DailyQuizResult>> pendingUploadResults() async {
    await _ensureResults();
    final synced = await _syncedFingerprints();
    return [
      for (final result in _results ?? const <DailyQuizResult>[])
        if (!synced.contains(_fingerprint(result))) result,
    ];
  }

  Future<void> syncLocalResultsToFirebase() async {
    if (FirebaseAuth.instance.currentUser == null) return;
    final pending = await pendingUploadResults();
    if (pending.isEmpty) return;
    final sync = FirebaseSyncService();
    final synced = await _syncedFingerprints();
    var changed = false;
    for (final result in pending) {
      final ok = await sync.syncDailyQuizResult(result);
      if (!ok) continue;
      synced.add(_fingerprint(result));
      changed = true;
    }
    if (changed) await _writeSyncedFingerprints(synced);
  }

  Future<int?> syncCursor() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_cursorPref);
  }

  Future<void> commitSyncCursor(int? milliseconds) async {
    if (milliseconds == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_cursorPref, milliseconds);
  }

  String _fingerprint(DailyQuizResult result) => jsonEncode(result.toJson());

  Future<Set<String>> _syncedFingerprints() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_syncedPref)?.toSet() ?? <String>{};
  }

  Future<void> _rememberSynced(Iterable<DailyQuizResult> results) async {
    if (results.isEmpty) return;
    final synced = await _syncedFingerprints();
    final before = synced.length;
    for (final result in results) {
      synced.add(_fingerprint(result));
    }
    if (synced.length != before) await _writeSyncedFingerprints(synced);
  }

  Future<void> _writeSyncedFingerprints(Set<String> synced) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_syncedPref, synced.toList());
  }

  Future<bool> reminderEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_reminderEnabledPref) ?? true;
  }

  Future<({int hour, int minute})> reminderTime() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      hour: prefs.getInt(_reminderHourPref) ?? defaultReminderHour,
      minute: prefs.getInt(_reminderMinutePref) ?? defaultReminderMinute,
    );
  }

  Future<void> setReminderEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_reminderEnabledPref, enabled);
  }

  Future<void> setReminderTime({required int hour, required int minute}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_reminderHourPref, hour);
    await prefs.setInt(_reminderMinutePref, minute);
  }

  Future<void> _ensureBank() {
    return _bankLoad ??= _loadBank();
  }

  Future<void> _ensureResults() {
    return _resultsLoad ??= _loadResults();
  }

  Future<void> _loadBank() async {
    DailyQuizBank? bank;
    if (FirebaseAuth.instance.currentUser != null) {
      bank = await _fetchBankFromFirestore();
    }
    bank ??= await _cachedBank();
    bank ??= await _assetBank();
    _bank = bank ?? const DailyQuizBank();
  }

  /// Live source when signed in. Dated `dailyQuizzes/{date}` still overlays this.
  Future<DailyQuizBank?> _fetchBankFromFirestore() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('dailyQuizBank')
          .doc('current')
          .get()
          .timeout(_fetchTimeout);
      if (!snapshot.exists || snapshot.data() == null) return null;
      final remote = DailyQuizBank.fromMap(snapshot.data()!);
      if (remote.packs.isEmpty) return null;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_bankPref, jsonEncode(remote.toMap()));
      return remote;
    } catch (e) {
      debugPrint('DailyQuizService: Firestore bank fetch failed: $e');
      return null;
    }
  }

  Future<DailyQuizBank?> _cachedBank() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_bankPref);
      if (cached == null || cached.isEmpty) return null;
      final remote = DailyQuizBank.fromMap(
        Map<String, dynamic>.from(jsonDecode(cached) as Map),
      );
      return remote.packs.isNotEmpty ? remote : null;
    } catch (e) {
      debugPrint('DailyQuizService: cached bank failed: $e');
      return null;
    }
  }

  /// Offline / unsigned-in fallback. Not used when Firestore returns packs.
  Future<DailyQuizBank?> _assetBank() async {
    try {
      final raw = await rootBundle.loadString(assetPath);
      final bank = DailyQuizBank.fromMap(
        Map<String, dynamic>.from(jsonDecode(raw) as Map),
      );
      return bank.packs.isNotEmpty ? bank : null;
    } catch (e) {
      debugPrint('DailyQuizService: asset bank failed: $e');
      return null;
    }
  }

  Future<DailyQuizPack?> _fetchDatedPack(String key) async {
    if (_datedPackCacheKey == key && _datedPackCache != null) {
      return _datedPackCache;
    }
    if (FirebaseAuth.instance.currentUser == null) return null;
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('dailyQuizzes')
          .doc(key)
          .get()
          .timeout(_fetchTimeout);
      if (!snapshot.exists || snapshot.data() == null) return null;
      final pack = DailyQuizPack.fromMap({
        'id': snapshot.data()?['id'] ?? key,
        ...snapshot.data()!,
      });
      if (!pack.isValid) return null;
      _datedPackCache = pack;
      _datedPackCacheKey = key;
      return pack;
    } catch (e) {
      debugPrint('DailyQuizService: dated pack $key failed: $e');
      return null;
    }
  }

  Future<void> _loadResults() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_resultsPref);
      if (raw == null || raw.isEmpty) {
        _results = [];
        return;
      }
      final list = jsonDecode(raw) as List<dynamic>;
      _results =
          list
              .whereType<Map>()
              .map(
                (item) =>
                    DailyQuizResult.fromJson(Map<String, dynamic>.from(item)),
              )
              .where((item) => item.dateKey.isNotEmpty)
              .toList();
    } catch (e) {
      debugPrint('DailyQuizService: load results failed: $e');
      _results = [];
    }
  }

  void _notifyResultsChanged() {
    resultsRevision.value++;
  }

  Future<void> _persistResults() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _resultsPref,
      jsonEncode((_results ?? []).map((item) => item.toJson()).toList()),
    );
  }

  Future<void> rememberUploaded(DailyQuizResult result) {
    return _rememberSynced([result]);
  }

  Future<void> _syncResult(DailyQuizResult result) async {
    if (FirebaseAuth.instance.currentUser == null) return;
    final ok = await FirebaseSyncService().syncDailyQuizResult(result);
    if (!ok) return;
    final synced = await _syncedFingerprints();
    synced.add(_fingerprint(result));
    await _writeSyncedFingerprints(synced);
  }
}
