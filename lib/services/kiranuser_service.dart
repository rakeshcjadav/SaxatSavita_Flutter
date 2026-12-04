import 'dart:convert';

import 'package:saxatsavita_flutter/models/kiranuserinfo_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KiranUserService {
  static final KiranUserService _instance = KiranUserService._internal();
  factory KiranUserService() => _instance;
  KiranUserService._internal();

  static const _cachePrefix = 'kiran_user_info_cache_';
  static const _cursorPrefix = 'kiran_user_info_sync_ms_';

  List<KiranUserInfo> _kiranUserInfoList = [];
  bool _restored = false;
  String? _restoredForUid;
  int? _pendingSyncCursorMs;
  Future<void> _persistTail = Future<void>.value();

  void clearMemory() {
    _kiranUserInfoList = [];
    _restored = false;
    _restoredForUid = null;
    _pendingSyncCursorMs = null;
  }

  /// Restores the last saved progress so a later sync can download only changes.
  Future<void> restoreFromDisk(String uid) async {
    if (uid.isEmpty) return;
    if (_restored && _restoredForUid == uid) return;
    if (_restoredForUid != null && _restoredForUid != uid) {
      _kiranUserInfoList = [];
      _pendingSyncCursorMs = null;
    }
    _restored = true;
    _restoredForUid = uid;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('$_cachePrefix$uid');
      if (raw == null || raw.isEmpty) return;
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      final saved = <KiranUserInfo>[];
      for (final item in decoded) {
        if (item is Map) {
          saved.add(KiranUserInfo.fromJson(Map<String, dynamic>.from(item)));
        }
      }
      if (saved.isEmpty) return;
      insertKiranUserInfoList(saved);
    } catch (e) {
      _restored = false;
    }
  }

  /// Saves progress that differs from a fresh install.
  ///
  /// Writes run one after another so a later edit cannot be overwritten by
  /// an earlier save that was still reading the list.
  Future<void> persist(String uid) {
    final scheduled = _persistTail.then((_) => _persistNow(uid));
    _persistTail = scheduled.catchError((_) {});
    return scheduled;
  }

  Future<void> _persistNow(String uid) async {
    if (uid.isEmpty || _kiranUserInfoList.isEmpty) return;
    final changed =
        _kiranUserInfoList
            .where(
              (info) =>
                  info.readCount != 0 ||
                  info.progress != 0 ||
                  info.isFavourite != 0 ||
                  (info.note != null && info.note!.isNotEmpty),
            )
            .map((info) => info.toJson())
            .toList();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_cachePrefix$uid', jsonEncode(changed));
  }

  Future<int?> syncCursor(String uid) async {
    if (uid.isEmpty) return null;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('$_cursorPrefix$uid');
  }

  void stageSyncCursor(int? milliseconds) {
    _pendingSyncCursorMs = milliseconds;
  }

  Future<void> commitSyncCursor(String uid) async {
    final milliseconds = _pendingSyncCursorMs;
    if (uid.isEmpty || milliseconds == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$_cursorPrefix$uid', milliseconds);
    _pendingSyncCursorMs = null;
  }

  List<KiranUserInfo> get kiranUserInfoList {
    if (_kiranUserInfoList.isEmpty) {
      buildKiranUserInfoList();
    }
    return _kiranUserInfoList;
  }

  set kiranUserInfoList(List<KiranUserInfo> list) {
    _kiranUserInfoList = list;
  }

  void insertKiranUserInfoList(List<KiranUserInfo> list) {
    if (_kiranUserInfoList.isEmpty) {
      _kiranUserInfoList = [];
      buildKiranUserInfoList();
    }
    if (_kiranUserInfoList.isNotEmpty) {
      // list is subset of existing list, so update existing entries
      for (var newInfo in list) {
        final index = _kiranUserInfoList.indexWhere(
          (k) => k.kiranIndex == newInfo.kiranIndex,
        );
        if (index >= 0) {
          _kiranUserInfoList[index] = newInfo;
        } else {
          _kiranUserInfoList.add(newInfo);
        }
      }
    } else {
      _kiranUserInfoList = list;
    }
  }

  KiranUserInfo getKiranUserInfo(int kiranIndex) {
    if (_kiranUserInfoList.isEmpty) {
      _kiranUserInfoList = [];
      buildKiranUserInfoList();
    }
    return _kiranUserInfoList[kiranIndex - 1];
  }

  void buildKiranUserInfoList() {
    if (_kiranUserInfoList.isNotEmpty) {
      return;
    }
    final List<Range> listRanges = [
      Range(1, 170),
      Range(171, 362),
      Range(363, 501),
      Range(502, 600),
      Range(601, 697),
    ];

    int iPart = 1;
    for (final part in listRanges) {
      for (int i = part.lower; i <= part.upper; i++) {
        _kiranUserInfoList.add(
          KiranUserInfo(
            kiranIndex: i,
            listIndex: i - part.lower,
            partNumber: iPart,
          ),
        );
      }
      iPart++;
    }
  }
}
