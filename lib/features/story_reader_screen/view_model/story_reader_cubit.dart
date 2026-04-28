import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';

import '../../../models/story_page_model.dart';
import '../../../models/story_page_timing.dart';
import '../../../features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';
import '../../../features/stories/view_model/audio_cubit.dart';
import '../../../features/stories/view_model/stories_cubit.dart';
import '../../../core/services/protected_image_loader.dart';
import '../view/widgets/audio_mapper.dart';

enum StoryReaderStatus { initial, loading, ready, subscriptionRequired, error }

// ─────────────────────────────────────────────────────────────────────────────
// State
// ─────────────────────────────────────────────────────────────────────────────

class StoryReaderState {
  // ── Navigation ─────────────────────────────────────────────────────────────
  /// Primary UI index — the page currently displayed in the PageView.
  final int currentPageIndex;
  final int totalPages;

  /// Number of spreads (two-page groups) provided by the backend.
  /// Kept in state for subscription-lock and audio-mapping calculations.
  final int totalSpreads;

  // ── Status ──────────────────────────────────────────────────────────────────
  final StoryReaderStatus status;
  final String? errorMessage;

  // ── Audio ───────────────────────────────────────────────────────────────────
  final bool isReadAloudEnabled;
  final bool isPlaying;
  final Duration currentAudioPosition;
  final Duration totalAudioDuration;

  // ── Content ─────────────────────────────────────────────────────────────────
  final List<StoryPageModel> spreads;
  final List<StoryPageTiming> pageTimings;

  // ── Access control ──────────────────────────────────────────────────────────
  final Set<int> lockedPages;
  final int? firstLockedPageIndex;

  // ── Preload progress ────────────────────────────────────────────────────────
  final int preloadedCount;
  final int totalImagesToPreload;

  // ── Quiz ────────────────────────────────────────────────────────────────────
  final bool showQuiz;

  const StoryReaderState({
    this.currentPageIndex = 0,
    this.totalPages = 0,
    this.totalSpreads = 0,
    this.status = StoryReaderStatus.initial,
    this.errorMessage,
    this.isReadAloudEnabled = false,
    this.isPlaying = false,
    this.currentAudioPosition = Duration.zero,
    this.totalAudioDuration = Duration.zero,
    this.spreads = const [],
    this.pageTimings = const [],
    this.lockedPages = const {},
    this.firstLockedPageIndex,
    this.preloadedCount = 0,
    this.totalImagesToPreload = 0,
    this.showQuiz = false,
  });

  // ── Computed properties ─────────────────────────────────────────────────────

  /// The spread (two-page pair) the current page belongs to.
  int get currentSpreadIndex => currentPageIndex ~/ 2;

  bool get hasNextPage => currentPageIndex < totalPages - 1;
  bool get hasPreviousPage => currentPageIndex > 0;

  double get pageProgress =>
      totalPages > 0 ? (currentPageIndex + 1) / totalPages : 0;

  bool get isSubscriptionRequired =>
      status == StoryReaderStatus.subscriptionRequired;

  bool isPageLocked(int index) => lockedPages.contains(index);

  bool get hasLockedPages => lockedPages.isNotEmpty;

  double get audioProgress => totalAudioDuration.inMilliseconds > 0
      ? currentAudioPosition.inMilliseconds / totalAudioDuration.inMilliseconds
      : 0.0;

  double get preloadProgress =>
      totalImagesToPreload > 0 ? preloadedCount / totalImagesToPreload : 0.0;

  StoryReaderState copyWith({
    int? currentPageIndex,
    int? totalPages,
    int? totalSpreads,
    StoryReaderStatus? status,
    String? errorMessage,
    bool? isReadAloudEnabled,
    bool? isPlaying,
    Duration? currentAudioPosition,
    Duration? totalAudioDuration,
    List<StoryPageModel>? spreads,
    List<StoryPageTiming>? pageTimings,
    Set<int>? lockedPages,
    int? firstLockedPageIndex,
    int? preloadedCount,
    int? totalImagesToPreload,
    bool? showQuiz,
  }) {
    return StoryReaderState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      totalPages: totalPages ?? this.totalPages,
      totalSpreads: totalSpreads ?? this.totalSpreads,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isReadAloudEnabled: isReadAloudEnabled ?? this.isReadAloudEnabled,
      isPlaying: isPlaying ?? this.isPlaying,
      currentAudioPosition: currentAudioPosition ?? this.currentAudioPosition,
      totalAudioDuration: totalAudioDuration ?? this.totalAudioDuration,
      spreads: spreads ?? this.spreads,
      pageTimings: pageTimings ?? this.pageTimings,
      lockedPages: lockedPages ?? this.lockedPages,
      firstLockedPageIndex: firstLockedPageIndex ?? this.firstLockedPageIndex,
      preloadedCount: preloadedCount ?? this.preloadedCount,
      totalImagesToPreload: totalImagesToPreload ?? this.totalImagesToPreload,
      showQuiz: showQuiz ?? this.showQuiz,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Cubit
// ─────────────────────────────────────────────────────────────────────────────

class StoryReaderCubit extends Cubit<StoryReaderState> {
  final AudioCubit _audioCubit;
  final StoriesCubit _storiesCubit;
  final String storyId;
  final ProtectedImageLoader _imageLoader = ProtectedImageLoader();

  StreamSubscription<Duration>? _audioPositionSub;
  StreamSubscription<Duration?>? _audioDurationSub;
  StreamSubscription<PlayerState>? _audioStateSub;

  /// Maps audio timestamps ↔ single-page indices.
  AudioPageMapper _audioPageMapper = AudioPageMapper([]);

  bool _subscriptionRequiredDetected = false;
  int _preloadedCount = 0;

  // Throttle: only emit position updates every 100 ms (≈10/s) to keep
  // the BlocBuilder for the audio footer from rebuilding too frequently.
  int _lastEmittedPositionMs = -1;

  // Debounce rapid auto-page-turns driven by the audio position stream.
  int _lastAutoPageTurnEpochMs = 0;
  static const int _autoPageDebounceMs = 700;

  StoryReaderCubit({
    required this.storyId,
    required AudioCubit audioCubit,
    required StoriesCubit storiesCubit,
  }) : _audioCubit = audioCubit,
       _storiesCubit = storiesCubit,
       super(const StoryReaderState());

  // ── Initialization ─────────────────────────────────────────────────────────

  Future<void> initialize() async {
    emit(state.copyWith(status: StoryReaderStatus.loading));

    await _storiesCubit.getStoriesRetrieve(storyId: storyId);

    if (_storiesCubit.storiesRetrieveModel == null) {
      emit(
        state.copyWith(
          status: StoryReaderStatus.error,
          errorMessage: 'Failed to load story',
        ),
      );
      return;
    }

    final storyModel = _storiesCubit.storiesRetrieveModel!;
    final spreads = _buildSpreads(storyModel);
    final pageTimings = PageTimingHelper.buildTimings(storyModel.pages ?? []);

    // Build the audio↔page mapper immediately so it's ready before playback.
    _audioPageMapper = AudioPageMapper(pageTimings);

    final audioUrl = storyModel.accentAudioFiles?.arEg?.url;

    final totalPages =
        storyModel.pages
            ?.where((p) => p.images?.ar != null && p.images!.ar!.isNotEmpty)
            .length ??
        0;

    // Deduplicated set of image URLs for preloading
    final allUrls = <String>{};
    for (final spread in spreads) {
      if (spread.imageUrl1.isNotEmpty) allUrls.add(spread.imageUrl1);
      if (spread.imageUrl2.isNotEmpty) allUrls.add(spread.imageUrl2);
    }

    emit(
      state.copyWith(
        status: StoryReaderStatus.loading,
        spreads: spreads,
        pageTimings: pageTimings,
        totalSpreads: spreads.length,
        totalPages: totalPages,
        isReadAloudEnabled: audioUrl != null && audioUrl.isNotEmpty,
        totalImagesToPreload: allUrls.length,
        preloadedCount: 0,
      ),
    );

    // Parallel preload — emit progress on each completion for the loading bar.
    _preloadedCount = 0;
    await Future.wait(
      allUrls.map((url) async {
        try {
          await _imageLoader.loadImage(url);
        } catch (e) {
          log('Preload error for $url: $e');
        }
        if (!isClosed) {
          emit(state.copyWith(preloadedCount: ++_preloadedCount));
        }
      }),
      eagerError: false,
    );

    if (isClosed) return;

    emit(state.copyWith(status: StoryReaderStatus.ready));
    _setupAudioListeners();
  }

  List<StoryPageModel> _buildSpreads(GetStoriesRetrieveModel storyModel) {
    final allPages = storyModel.pages ?? [];
    final validPages =
        allPages
            .where((p) => p.images?.ar != null && p.images!.ar!.isNotEmpty)
            .toList()
          ..sort((a, b) => (a.pageNumber ?? 0).compareTo(b.pageNumber ?? 0));

    final spreads = <StoryPageModel>[];
    for (int i = 0; i < validPages.length; i += 2) {
      final page1 = validPages[i];
      final page2 = i + 1 < validPages.length
          ? validPages[i + 1]
          : validPages[i];
      final audioStart = (page1.accentTimings?.arEg?.audioStart ?? 0.0)
          .toDouble();
      spreads.add(
        StoryPageModel(
          imageUrl1: page1.images?.ar ?? '',
          imageUrl2: page2.images?.ar ?? '',
          pageNumber: (i ~/ 2) + 1,
          startTime: audioStart,
        ),
      );
    }
    return spreads;
  }

  // ── Audio listeners ─────────────────────────────────────────────────────────

  void _setupAudioListeners() {
    _audioPositionSub = _audioCubit.player.positionStream.listen(
      _onPositionEvent,
      onError: (e, s) => log('Audio position error: $e'),
    );

    _audioDurationSub = _audioCubit.player.durationStream.listen((Duration? d) {
      if (!isClosed && d != null) {
        emit(state.copyWith(totalAudioDuration: d));
      }
    }, onError: (e, s) => log('Audio duration error: $e'));

    _audioStateSub = _audioCubit.player.playerStateStream.listen((
      PlayerState ps,
    ) {
      if (!isClosed && state.isPlaying != ps.playing) {
        emit(state.copyWith(isPlaying: ps.playing));
      }
    }, onError: (e, s) => log('Audio state error: $e'));
  }

  void _onPositionEvent(Duration position) {
    final posMs = position.inMilliseconds;

    // ── Throttle UI position emits to ≈10 per second ─────────────────────
    if ((posMs - _lastEmittedPositionMs).abs() >= 100) {
      _lastEmittedPositionMs = posMs;
      if (!isClosed) emit(state.copyWith(currentAudioPosition: position));
    }

    // ── Auto page-sync ─────────────────────────────────────────────────────
    if (!state.isReadAloudEnabled ||
        !state.isPlaying ||
        _audioPageMapper.isEmpty)
      return;

    final targetPage = _audioPageMapper.audioTimeToPageIndex(posMs / 1000.0);
    if (targetPage == null || targetPage == state.currentPageIndex) return;

    // Debounce: ignore turns that come too close together (e.g. seek jitter).
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    if (nowMs - _lastAutoPageTurnEpochMs < _autoPageDebounceMs) return;
    _lastAutoPageTurnEpochMs = nowMs;

    _navigateToPage(targetPage);
  }

  // ── Navigation ─────────────────────────────────────────────────────────────

  /// Central navigation method. Validates bounds and emits once.
  void _navigateToPage(int pageIndex) {
    if (pageIndex < 0 || pageIndex >= state.totalPages) return;
    if (pageIndex == state.currentPageIndex) return;
    if (!isClosed) emit(state.copyWith(currentPageIndex: pageIndex));
  }

  /// Called by the PageView's [onPageChanged] when the user swipes.
  ///
  /// Intentionally does NOT seek the audio: the user is free to browse pages
  /// independently while audio continues playing. The position stream will
  /// auto-advance the page again when the audio catches up.
  void onUserNavigatedToPage(int pageIndex) {
    if (pageIndex == state.currentPageIndex) return;
    if (!isClosed) emit(state.copyWith(currentPageIndex: pageIndex));
    // Fire-and-forget access check (no await — don't block the UI)
    _checkPageAccess(pageIndex).ignore();
  }

  void goToPage(int pageIndex) => _navigateToPage(pageIndex);

  void goToNextPage() {
    if (state.hasNextPage) _navigateToPage(state.currentPageIndex + 1);
  }

  void goToPreviousPage() {
    if (state.hasPreviousPage) _navigateToPage(state.currentPageIndex - 1);
  }

  /// Skip-next: jumps one full spread (2 pages) forward — mirrors the
  /// skip-next button in the audio footer.
  void goToNextSpread() {
    final target = (state.currentPageIndex + 2).clamp(0, state.totalPages - 1);
    _navigateToPage(target);
  }

  /// Skip-previous: jumps one full spread (2 pages) backward.
  void goToPreviousSpread() {
    final target = (state.currentPageIndex - 2).clamp(0, state.totalPages - 1);
    _navigateToPage(target);
  }

  void goToFirstPage() => _navigateToPage(0);

  // ── Audio playback ─────────────────────────────────────────────────────────

  /// Starts read-aloud from the **current page's** audio start time.
  ///
  /// Behaviour:
  ///  • First call  – loads the URL and seeks to [currentPageIndex]'s time.
  ///  • Subsequent calls (after pause) – resumes from the current position;
  ///    no seek so the user's place is preserved.
  Future<void> playReadAloud() async {
    final audioUrl =
        _storiesCubit.storiesRetrieveModel?.accentAudioFiles?.arEg?.url;
    if (audioUrl == null || audioUrl.isEmpty) return;

    // If just_audio already has the file loaded, resume without resetting.
    final alreadyLoaded = _audioCubit.player.duration != null;
    _lastAutoPageTurnEpochMs = 0;

    await _audioCubit.play(audioUrl);

    if (!alreadyLoaded) {
      // First load: seek to the start of the current page's spread so the
      // narration matches what the user is looking at.
      final pageStartSec = _audioPageMapper.pageIndexToAudioTime(
        state.currentPageIndex,
      );

      if (pageStartSec != null && pageStartSec > 0.5) {
        // just_audio needs a moment to finish setUrl() before seeking.
        await Future.delayed(const Duration(milliseconds: 200));
        if (!isClosed) {
          await _audioCubit.seek(
            Duration(milliseconds: (pageStartSec * 1000).round()),
          );
        }
      }
    }
  }

  Future<void> pauseReadAloud() => _audioCubit.pause();

  Future<void> stopReadAloud() async {
    await _audioCubit.stop();
    _lastAutoPageTurnEpochMs = 0;
  }

  Future<void> toggleReadAloud() async {
    if (_audioCubit.state.isPlaying) {
      await pauseReadAloud();
    } else {
      await playReadAloud();
    }
  }

  Future<void> togglePlayPause() => toggleReadAloud();

  /// Seek forward [seconds] in the audio and sync the displayed page.
  Future<void> seekForward({int seconds = 10}) async {
    final newPos = state.currentAudioPosition + Duration(seconds: seconds);
    final clamped = newPos > state.totalAudioDuration
        ? state.totalAudioDuration
        : newPos;
    await _audioCubit.seek(clamped);
    _syncPageToAudioSeconds(clamped.inMilliseconds / 1000.0);
  }

  /// Seek backward [seconds] in the audio and sync the displayed page.
  Future<void> seekBackward({int seconds = 10}) async {
    final newPos = state.currentAudioPosition - Duration(seconds: seconds);
    final clamped = newPos.isNegative ? Duration.zero : newPos;
    await _audioCubit.seek(clamped);
    _syncPageToAudioSeconds(clamped.inMilliseconds / 1000.0);
  }

  /// Called from the seek slider's [onChanged] callback.
  void updatePageFromPosition(double seconds) =>
      _syncPageToAudioSeconds(seconds);

  void _syncPageToAudioSeconds(double seconds) {
    final targetPage = _audioPageMapper.audioTimeToPageIndex(seconds);
    if (targetPage != null && targetPage != state.currentPageIndex) {
      _navigateToPage(targetPage);
    }
  }

  // ── Access / subscription ──────────────────────────────────────────────────

  /// Public entry point kept for backward-compat with the old spread API.
  Future<void> checkPageAccess(int pageIndex) => _checkPageAccess(pageIndex);

  Future<void> _checkPageAccess(int pageIndex) async {
    if (_subscriptionRequiredDetected) return;
    final spreadIndex = pageIndex ~/ 2;
    if (spreadIndex < 0 || spreadIndex >= state.spreads.length) return;

    final spread = state.spreads[spreadIndex];

    if (spread.imageUrl1.isNotEmpty) {
      final r1 = await _imageLoader.loadImage(spread.imageUrl1);
      if (r1.isSubscriptionRequired) {
        _handleSubscriptionRequired(spreadIndex);
        return;
      }
    }
    if (spread.imageUrl2.isNotEmpty && spread.imageUrl2 != spread.imageUrl1) {
      final r2 = await _imageLoader.loadImage(spread.imageUrl2);
      if (r2.isSubscriptionRequired) {
        _handleSubscriptionRequired(spreadIndex);
      }
    }
  }

  void _handleSubscriptionRequired(int firstLockedSpreadIndex) {
    _subscriptionRequiredDetected = true;

    final locked = <int>{};
    for (int i = firstLockedSpreadIndex; i < state.totalSpreads; i++) {
      locked.add(i * 2);
      locked.add(i * 2 + 1);
    }

    if (!isClosed) {
      emit(
        state.copyWith(
          status: StoryReaderStatus.subscriptionRequired,
          lockedPages: locked,
          firstLockedPageIndex: firstLockedSpreadIndex * 2,
        ),
      );
    }
  }

  void clearSubscriptionRequired() {
    _subscriptionRequiredDetected = false;
    if (!isClosed) {
      emit(
        state.copyWith(
          status: StoryReaderStatus.ready,
          lockedPages: {},
          firstLockedPageIndex: null,
        ),
      );
    }
  }

  // ── Quiz ───────────────────────────────────────────────────────────────────

  void showQuiz() => emit(state.copyWith(showQuiz: true));
  void hideQuiz() => emit(state.copyWith(showQuiz: false));

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  Future<void> close() {
    _audioPositionSub?.cancel();
    _audioDurationSub?.cancel();
    _audioStateSub?.cancel();
    return super.close();
  }
}
