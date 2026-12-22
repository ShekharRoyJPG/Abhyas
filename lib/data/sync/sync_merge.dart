/// Result of comparing a local record against an incoming remote record.
enum MergeWinner {
  local,
  remote,
}

/// Pure-Dart last-writer-wins conflict resolver (Section 10.5).
///
/// Compares `updatedAt` (UTC epoch ms) and tie-breaks deterministically by
/// lexicographic `deviceId`.
abstract final class SyncMerge {
  static MergeWinner resolve({
    required int localUpdatedAt,
    required String localDeviceId,
    required int remoteUpdatedAt,
    required String remoteDeviceId,
  }) {
    if (remoteUpdatedAt > localUpdatedAt) return MergeWinner.remote;
    if (remoteUpdatedAt < localUpdatedAt) return MergeWinner.local;
    return remoteDeviceId.compareTo(localDeviceId) >= 0
        ? MergeWinner.remote
        : MergeWinner.local;
  }
}
