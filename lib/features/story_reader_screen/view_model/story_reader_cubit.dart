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

enum StoryReaderStatus { initial, loading, ready, subscriptionRequired, error }

class StoryReaderState {
  final StoryReaderStatus status;
  final int currentSpreadIndex;
  final int currentPageIndex;
  final int totalSpreads;
  final int totalPages;
  final bool isReadAloudEnabled;
  final bool isPlaying;
  final Duration currentAudioPosition;
  final Duration totalAudioDuration;
  final bool showQuiz;
  final String? errorMessage;
  final List<StoryPageModel> spreads;
  final List<StoryPageTiming> pageTimings;
  final Set<int> lockedPages;
  final int? firstLockedPageIndex;

  const StoryReaderState({
    this.status = StoryReaderStatus.initial,
    this.currentSpreadIndex = 0,
    this.currentPageIndex = 0,
    this.totalSpreads = 0,
    this.totalPages = 0,
    this.isReadAloudEnabled = false,
    this.isPlaying = false,
    this.currentAudioPosition = Duration.zero,
    this.totalAudioDuration = Duration.zero,
    this.showQuiz = false,
    this.errorMessage,
    this.spreads = const [],
    this.pageTimings = const [],
    this.lockedPages = const {},
    this.firstLockedPageIndex,
  });

  StoryReaderState copyWith({
    StoryReaderStatus? status,
    int? currentSpreadIndex,
    int? currentPageIndex,
    int? totalSpreads,
    int? totalPages,
    bool? isReadAloudEnabled,
    bool? isPlaying,
    Duration? currentAudioPosition,
    Duration? totalAudioDuration,
    bool? showQuiz,
    String? errorMessage,
    List<StoryPageModel>? spreads,
    List<StoryPageTiming>? pageTimings,
    Set<int>? lockedPages,
    int? firstLockedPageIndex,
  }) {
    return StoryReaderState(
      status: status ?? this.status,
      currentSpreadIndex: currentSpreadIndex ?? this.currentSpreadIndex,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      totalSpreads: totalSpreads ?? this.totalSpreads,
      totalPages: totalPages ?? this.totalPages,
      isReadAloudEnabled: isReadAloudEnabled ?? this.isReadAloudEnabled,
      isPlaying: isPlaying ?? this.isPlaying,
      currentAudioPosition: currentAudioPosition ?? this.currentAudioPosition,
      totalAudioDuration: totalAudioDuration ?? this.totalAudioDuration,
      showQuiz: showQuiz ?? this.showQuiz,
      errorMessage: errorMessage ?? this.errorMessage,
      spreads: spreads ?? this.spreads,
      pageTimings: pageTimings ?? this.pageTimings,
      lockedPages: lockedPages ?? this.lockedPages,
      firstLockedPageIndex: firstLockedPageIndex ?? this.firstLockedPageIndex,
    );
  }

  bool get hasNextSpread => currentSpreadIndex < totalSpreads - 1;
  bool get hasPreviousSpread => currentSpreadIndex > 0;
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
}

class StoryReaderCubit extends Cubit<StoryReaderState> {
  final AudioCubit _audioCubit;
  final StoriesCubit _storiesCubit;
  final String storyId;
  final ProtectedImageLoader _imageLoader = ProtectedImageLoader();

  StreamSubscription<Duration>? _audioPositionSub;
  StreamSubscription<Duration?>? _audioDurationSub;
  StreamSubscription<PlayerState>? _audioStateSub;
  double _lastAutoPageTime = -1;
  bool _subscriptionRequiredDetected = false;
  bool _isAnimatingFlip = false;

  StoryReaderCubit({
    required this.storyId,
    required AudioCubit audioCubit,
    required StoriesCubit storiesCubit,
  }) : _audioCubit = audioCubit,
       _storiesCubit = storiesCubit,
       super(const StoryReaderState());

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
    final audioUrl = storyModel.accentAudioFiles?.arEg?.url;
    final totalPages =
        storyModel.pages
            ?.where((p) => p.images?.ar != null && p.images!.ar!.isNotEmpty)
            .length ??
        0;

    emit(
      state.copyWith(
        status: StoryReaderStatus.ready,
        spreads: spreads,
        pageTimings: pageTimings,
        totalSpreads: spreads.length,
        totalPages: totalPages,
        isReadAloudEnabled: audioUrl != null && audioUrl.isNotEmpty,
      ),
    );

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

  void _setupAudioListeners() {
    // Position stream: directly provides Duration
    _audioPositionSub = _audioCubit.player.positionStream.listen(
      (Duration position) {
        _onAudioPositionChanged(position.inMilliseconds / 1000.0);
      },
      onError: (e, stack) {
        log('Audio position error: $e');
      },
    );

    // Duration stream
    _audioDurationSub = _audioCubit.player.durationStream.listen(
      (Duration? duration) {
        if (!isClosed && duration != null) {
          emit(state.copyWith(totalAudioDuration: duration));
        }
      },
      onError: (e, stack) {
        log('Audio duration error: $e');
      },
    );

    // Player state stream
    _audioStateSub = _audioCubit.player.playerStateStream.listen(
      (PlayerState playerState) {
        final isPlaying = playerState.playing;
        if (!isClosed && state.isPlaying != isPlaying) {
          emit(state.copyWith(isPlaying: isPlaying));
        }
      },
      onError: (e, stack) {
        log('Audio state error: $e');
      },
    );
  }

  void _onAudioPositionChanged(double currentSeconds) {
    // Only emit position updates every 200ms to reduce rebuilds
    final positionMs = (currentSeconds * 1000).round();
    if (!isClosed && (positionMs % 200 == 0 || positionMs < 500)) {
      emit(
        state.copyWith(
          currentAudioPosition: Duration(milliseconds: positionMs),
        ),
      );
    }

    if (!state.isReadAloudEnabled || !state.isPlaying) return;
    if (state.pageTimings.isEmpty) return;

    final pageIndex = PageTimingHelper.findPageForPosition(
      state.pageTimings,
      currentSeconds,
    );

    if (pageIndex == null) return;

    final newSpreadIndex = PageTimingHelper.pageIndexToSpreadIndex(pageIndex);

    if (newSpreadIndex != state.currentSpreadIndex &&
        newSpreadIndex >= 0 &&
        newSpreadIndex < state.totalSpreads) {
      _animateToSpread(newSpreadIndex);
    }

    _checkAutoPageTurn(currentSeconds);
  }

  void _animateToSpread(int spreadIndex) {
    if (_isAnimatingFlip) return;
    if (spreadIndex == state.currentSpreadIndex) return;

    _isAnimatingFlip = true;
    emit(
      state.copyWith(
        currentSpreadIndex: spreadIndex,
        currentPageIndex: spreadIndex * 2,
      ),
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      _isAnimatingFlip = false;
    });
  }

  void _checkAutoPageTurn(double currentSeconds) {
    if (state.spreads.isEmpty) return;
    if (!state.hasNextSpread) return;

    final nextSpread = state.currentSpreadIndex + 1;
    if (nextSpread >= state.spreads.length) return;

    final nextStartTime = state.spreads[nextSpread].startTime;

    if (currentSeconds >= nextStartTime &&
        (currentSeconds - _lastAutoPageTime).abs() > 0.5) {
      _lastAutoPageTime = currentSeconds;
      goToNextSpread();
    }
  }

  void goToSpread(int index) {
    if (index < 0 || index >= state.totalSpreads) return;
    if (index == state.currentSpreadIndex) return;

    emit(
      state.copyWith(currentSpreadIndex: index, currentPageIndex: index * 2),
    );
  }

  void goToPage(int pageIndex) {
    if (pageIndex < 0 || pageIndex >= state.totalPages) return;

    final spreadIndex = PageTimingHelper.pageIndexToSpreadIndex(pageIndex);
    if (spreadIndex != state.currentSpreadIndex) {
      goToSpread(spreadIndex);
    }
  }

  void goToNextSpread() {
    if (state.hasNextSpread) {
      goToSpread(state.currentSpreadIndex + 1);
    }
  }

  void goToPreviousSpread() {
    if (state.hasPreviousSpread) {
      goToSpread(state.currentSpreadIndex - 1);
    }
  }

  void goToNextPage() {
    if (state.hasNextPage) {
      goToPage(state.currentPageIndex + 1);
    }
  }

  void goToPreviousPage() {
    if (state.hasPreviousPage) {
      goToPage(state.currentPageIndex - 1);
    }
  }

  void goToFirstPage() {
    goToSpread(0);
  }

  Future<void> seekForward({int seconds = 10}) async {
    final newPosition = state.currentAudioPosition + Duration(seconds: seconds);
    final maxDuration = state.totalAudioDuration;

    final clampedPosition = newPosition > maxDuration
        ? maxDuration
        : newPosition;
    await _audioCubit.seek(clampedPosition);

    updatePageFromPosition(clampedPosition.inMilliseconds / 1000.0);
  }

  Future<void> seekBackward({int seconds = 10}) async {
    final newPosition = state.currentAudioPosition - Duration(seconds: seconds);
    final clampedPosition = newPosition.isNegative
        ? Duration.zero
        : newPosition;
    await _audioCubit.seek(clampedPosition);

    updatePageFromPosition(clampedPosition.inMilliseconds / 1000.0);
  }

  void updatePageFromPosition(double position) {
    if (state.pageTimings.isEmpty) return;

    final pageIndex = PageTimingHelper.findPageForPosition(
      state.pageTimings,
      position,
    );

    if (pageIndex != null) {
      final spreadIndex = PageTimingHelper.pageIndexToSpreadIndex(pageIndex);
      if (spreadIndex != state.currentSpreadIndex) {
        goToSpread(spreadIndex);
      }
    }
  }

  void showQuiz() {
    emit(state.copyWith(showQuiz: true));
  }

  void hideQuiz() {
    emit(state.copyWith(showQuiz: false));
  }

  Future<void> playReadAloud() async {
    final audioUrl =
        _storiesCubit.storiesRetrieveModel?.accentAudioFiles?.arEg?.url;
    if (audioUrl == null || audioUrl.isEmpty) return;

    _lastAutoPageTime = -1;
    await _audioCubit.play(audioUrl);
  }

  Future<void> pauseReadAloud() async {
    await _audioCubit.pause();
  }

  Future<void> stopReadAloud() async {
    await _audioCubit.stop();
    _lastAutoPageTime = -1;
  }

  Future<void> toggleReadAloud() async {
    if (_audioCubit.state.isPlaying) {
      await pauseReadAloud();
    } else {
      await playReadAloud();
    }
  }

  Future<void> togglePlayPause() async {
    if (_audioCubit.state.isPlaying) {
      await pauseReadAloud();
    } else {
      await playReadAloud();
    }
  }

  Future<void> checkPageAccess(int pageIndex) async {
    final spreadIndex = PageTimingHelper.pageIndexToSpreadIndex(pageIndex);
    if (spreadIndex < 0 || spreadIndex >= state.spreads.length) return;
    if (_subscriptionRequiredDetected) return;

    final spread = state.spreads[spreadIndex];

    if (spread.imageUrl1.isNotEmpty) {
      final response1 = await _imageLoader.loadImage(spread.imageUrl1);
      if (response1.isSubscriptionRequired) {
        _handleSubscriptionRequired(spreadIndex);
        return;
      }
    }

    if (spread.imageUrl2.isNotEmpty && spread.imageUrl2 != spread.imageUrl1) {
      final response2 = await _imageLoader.loadImage(spread.imageUrl2);
      if (response2.isSubscriptionRequired) {
        _handleSubscriptionRequired(spreadIndex);
      }
    }
  }

  void _handleSubscriptionRequired(int firstLockedSpreadIndex) {
    _subscriptionRequiredDetected = true;

    final lockedPages = <int>{};
    for (int i = firstLockedSpreadIndex; i < state.totalSpreads; i++) {
      lockedPages.add(i * 2);
      lockedPages.add(i * 2 + 1);
    }

    emit(
      state.copyWith(
        status: StoryReaderStatus.subscriptionRequired,
        lockedPages: lockedPages,
        firstLockedPageIndex: firstLockedSpreadIndex * 2,
      ),
    );
  }

  void clearSubscriptionRequired() {
    _subscriptionRequiredDetected = false;
    emit(
      state.copyWith(
        status: StoryReaderStatus.ready,
        lockedPages: {},
        firstLockedPageIndex: null,
      ),
    );
  }

  @override
  Future<void> close() {
    _audioPositionSub?.cancel();
    _audioDurationSub?.cancel();
    _audioStateSub?.cancel();
    return super.close();
  }
}
