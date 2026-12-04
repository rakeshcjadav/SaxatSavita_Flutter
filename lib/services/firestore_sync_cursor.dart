/// Cursor for a collection that is stored locally and refreshed by `lastUpdated`.
///
/// An empty incremental read returns null so the stored cursor stays put.
/// A full snapshot with no server timestamps uses epoch, which still matches
/// later documents that have `lastUpdated` and does not jump past server time.
int? nextSyncCursorMs({
  required int? previousMs,
  required List<int?> documentUpdatedAtMs,
}) {
  if (documentUpdatedAtMs.isEmpty) {
    if (previousMs != null) return null;
    return 0;
  }

  var latest = previousMs ?? 0;
  var sawTimestamp = false;
  for (final stamp in documentUpdatedAtMs) {
    if (stamp == null) continue;
    sawTimestamp = true;
    if (stamp > latest) latest = stamp;
  }
  if (!sawTimestamp) return previousMs ?? 0;
  return latest;
}

class FirestoreQueryPage<T> {
  final List<T> items;
  final int? nextCursorMs;

  const FirestoreQueryPage({required this.items, this.nextCursorMs});
}
