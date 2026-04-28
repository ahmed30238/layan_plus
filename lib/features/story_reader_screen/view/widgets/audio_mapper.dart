// lib/features/story_reader_screen/view_model/audio_page_mapper.dart


import '../../../../models/story_page_timing.dart';

/// Pure utility that converts between audio timestamps (seconds) and
/// **single-page indices** used by the PageView.
///
/// ┌─────────────────────────────────────────────────────────────────────────┐
/// │  Backend layout (spreads)         →   Single-page layout                │
/// │  Spread 0 : pages [0, 1]          →   PageView pages 0 and 1            │
/// │  Spread 1 : pages [2, 3]          →   PageView pages 2 and 3            │
/// │  Spread N : pages [N*2, N*2+1]    →   PageView pages N*2 and N*2+1      │
/// └─────────────────────────────────────────────────────────────────────────┘
///
/// Core equations
/// ──────────────
///   pageIndex  → spreadIndex  :  pageIndex ~/ 2
///   spreadIndex → pageIndex   :  spreadIndex * 2   (left / first page)
///   audioTime  → spreadIndex  :  last spread whose audioStart ≤ audioTime
///   spreadIndex → audioTime   :  _timings[spreadIndex].audioStart
final class AudioPageMapper {
  /// Timings sorted ascending by [StoryPageTiming.audioStart].
  final List<StoryPageTiming> _timings;

  AudioPageMapper(List<StoryPageTiming> timings)
      : _timings = List<StoryPageTiming>.from(timings)
    ..sort((a, b) => a.audioStart.compareTo(b.audioStart));

  bool get isEmpty => _timings.isEmpty;
  bool get isNotEmpty => _timings.isNotEmpty;

  // ── audioTime → pageIndex ─────────────────────────────────────────────────

  /// Returns the single-page index for [seconds] of audio playback.
  ///
  /// Resolves to the **left page** (even index) of the matched spread so the
  /// reader always lands at the start of the relevant section.
  ///
  /// Returns `null` when there are no timings.
  int? audioTimeToPageIndex(double seconds) {
    if (_timings.isEmpty) return null;

    // Binary search: find the last index where audioStart ≤ seconds.
    int lo = 0, hi = _timings.length - 1, spreadIdx = 0;
    while (lo <= hi) {
      final mid = (lo + hi) ~/ 2;
      if (_timings[mid].audioStart <= seconds) {
        spreadIdx = mid;
        lo = mid + 1;
      } else {
        hi = mid - 1;
      }
    }
    return spreadIdx * 2; // left page of the matched spread
  }

  // ── pageIndex → audioTime ─────────────────────────────────────────────────

  /// Returns the audio start time (seconds) for [pageIndex].
  ///
  /// Both pages in the same spread share the same value, so pages `N*2` and
  /// `N*2+1` return identical timestamps.
  ///
  /// Returns `null` when there are no timings.
  /// Clamps to the last timing's start time if [pageIndex] is out of range.
  double? pageIndexToAudioTime(int pageIndex) {
    if (_timings.isEmpty) return null;
    final spreadIdx = pageIndex ~/ 2;
    if (spreadIdx >= _timings.length) return _timings.last.audioStart;
    return _timings[spreadIdx].audioStart;
  }

  // ── spreadIndex helpers (kept for internal subscription-lock logic) ────────

  /// Direct spread-index → audio time lookup.
  double? spreadIndexToAudioTime(int spreadIndex) {
    if (spreadIndex < 0 || spreadIndex >= _timings.length) return null;
    return _timings[spreadIndex].audioStart;
  }
}