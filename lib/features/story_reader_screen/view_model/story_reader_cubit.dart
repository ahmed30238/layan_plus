import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/story_page_model.dart';
import '../../../features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';
import '../../../features/stories/view_model/audio_cubit.dart';
import '../../../features/stories/view_model/stories_cubit.dart';
import '../../../core/services/protected_image_loader.dart';

enum StoryReaderStatus { initial, loading, ready, subscriptionRequired, error }

class StoryReaderState {
  final StoryReaderStatus status;
  final int currentPage;
  final int totalPages;
  final bool isReadAloudEnabled;
  final bool showQuiz;
  final String? errorMessage;
  final List<StoryPageModel> pages;
  final Set<int> lockedPages;
  final int? firstLockedPageIndex;

  const StoryReaderState({
    this.status = StoryReaderStatus.initial,
    this.currentPage = 0,
    this.totalPages = 0,
    this.isReadAloudEnabled = false,
    this.showQuiz = false,
    this.errorMessage,
    this.pages = const [],
    this.lockedPages = const {},
    this.firstLockedPageIndex,
  });

  StoryReaderState copyWith({
    StoryReaderStatus? status,
    int? currentPage,
    int? totalPages,
    bool? isReadAloudEnabled,
    bool? showQuiz,
    String? errorMessage,
    List<StoryPageModel>? pages,
    Set<int>? lockedPages,
    int? firstLockedPageIndex,
  }) {
    return StoryReaderState(
      status: status ?? this.status,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isReadAloudEnabled: isReadAloudEnabled ?? this.isReadAloudEnabled,
      showQuiz: showQuiz ?? this.showQuiz,
      errorMessage: errorMessage ?? this.errorMessage,
      pages: pages ?? this.pages,
      lockedPages: lockedPages ?? this.lockedPages,
      firstLockedPageIndex: firstLockedPageIndex ?? this.firstLockedPageIndex,
    );
  }

  bool get hasNextPage => currentPage < totalPages - 1;
  bool get hasPreviousPage => currentPage > 0;
  double get pageProgress => totalPages > 0 ? (currentPage + 1) / totalPages : 0;
  bool get isSubscriptionRequired => status == StoryReaderStatus.subscriptionRequired;
  bool isPageLocked(int index) => lockedPages.contains(index);
  bool get hasLockedPages => lockedPages.isNotEmpty;
}

class StoryReaderCubit extends Cubit<StoryReaderState> {
  final AudioCubit _audioCubit;
  final StoriesCubit _storiesCubit;
  final String storyId;
  final ProtectedImageLoader _imageLoader = ProtectedImageLoader();
  
  StreamSubscription? _audioPositionSub;
  double _lastAutoPageTime = -1;
  bool _subscriptionRequiredDetected = false;

  StoryReaderCubit({
    required this.storyId,
    required AudioCubit audioCubit,
    required StoriesCubit storiesCubit,
  })  : _audioCubit = audioCubit,
        _storiesCubit = storiesCubit,
        super(const StoryReaderState());

  Future<void> initialize() async {
    emit(state.copyWith(status: StoryReaderStatus.loading));
    
    await _storiesCubit.getStoriesRetrieve(storyId: storyId);
    
    if (_storiesCubit.storiesRetrieveModel == null) {
      emit(state.copyWith(
        status: StoryReaderStatus.error,
        errorMessage: 'Failed to load story',
      ));
      return;
    }

    final pages = _buildPages(_storiesCubit.storiesRetrieveModel!);
    final audioUrl = _storiesCubit.storiesRetrieveModel?.accentAudioFiles?.arEg?.url;

    emit(state.copyWith(
      status: StoryReaderStatus.ready,
      pages: pages,
      totalPages: pages.length,
      isReadAloudEnabled: audioUrl != null && audioUrl.isNotEmpty,
    ));

    _setupAudioListener();
  }

  List<StoryPageModel> _buildPages(GetStoriesRetrieveModel storyModel) {
    final allPages = storyModel.pages ?? [];
    final validPages = allPages
        .where((p) => p.images?.ar != null && p.images!.ar!.isNotEmpty)
        .toList()
      ..sort((a, b) => (a.pageNumber ?? 0).compareTo(b.pageNumber ?? 0));

    final storyPages = <StoryPageModel>[];
    for (int i = 0; i < validPages.length; i += 2) {
      final page1 = validPages[i];
      final page2 = i + 1 < validPages.length ? validPages[i + 1] : validPages[i];
      
      final audioStart = (page1.accentTimings?.arEg?.audioStart ?? 0.0).toDouble();
      
      storyPages.add(StoryPageModel(
        imageUrl1: page1.images?.ar ?? '',
        imageUrl2: page2.images?.ar ?? '',
        pageNumber: (i ~/ 2) + 1,
        startTime: audioStart,
      ));
    }

    return storyPages;
  }

  void _setupAudioListener() {
    _audioPositionSub = _audioCubit.player.onPositionChanged.listen((position) {
      _checkAutoPageTurn(position.inMilliseconds / 1000.0);
    });
  }

  void _checkAutoPageTurn(double currentSeconds) {
    if (!_audioCubit.state.isPlaying) return;
    if (state.pages.isEmpty) return;
    if (!state.hasNextPage) return;

    final nextPage = state.currentPage + 1;
    final nextPageStartTime = state.pages[nextPage].startTime;

    if (currentSeconds >= nextPageStartTime && 
        (currentSeconds - _lastAutoPageTime).abs() > 0.5) {
      _lastAutoPageTime = currentSeconds;
      goToNextPage();
    }
  }

  void goToPage(int index) {
    if (index < 0 || index >= state.totalPages) return;
    if (index == state.currentPage) return;

    emit(state.copyWith(currentPage: index));
  }

  void goToNextPage() {
    if (state.hasNextPage) {
      goToPage(state.currentPage + 1);
    }
  }

  void goToPreviousPage() {
    if (state.hasPreviousPage) {
      goToPage(state.currentPage - 1);
    }
  }

  void goToFirstPage() {
    goToPage(0);
  }

  void showQuiz() {
    emit(state.copyWith(showQuiz: true));
  }

  void hideQuiz() {
    emit(state.copyWith(showQuiz: false));
  }

  Future<void> playReadAloud() async {
    final audioUrl = _storiesCubit.storiesRetrieveModel?.accentAudioFiles?.arEg?.url;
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
      await stopReadAloud();
    } else {
      await playReadAloud();
    }
  }

  Future<void> checkPageAccess(int pageIndex) async {
    if (pageIndex < 0 || pageIndex >= state.pages.length) return;
    if (_subscriptionRequiredDetected) return;

    final page = state.pages[pageIndex];
    
    if (page.imageUrl1.isNotEmpty) {
      final response1 = await _imageLoader.loadImage(page.imageUrl1);
      if (response1.isSubscriptionRequired) {
        _handleSubscriptionRequired(pageIndex);
        return;
      }
    }

    if (page.imageUrl2.isNotEmpty && page.imageUrl2 != page.imageUrl1) {
      final response2 = await _imageLoader.loadImage(page.imageUrl2);
      if (response2.isSubscriptionRequired) {
        _handleSubscriptionRequired(pageIndex);
      }
    }
  }

  void _handleSubscriptionRequired(int firstLockedIndex) {
    _subscriptionRequiredDetected = true;

    final lockedPages = <int>{};
    for (int i = firstLockedIndex; i < state.totalPages; i++) {
      lockedPages.add(i);
    }

    emit(state.copyWith(
      status: StoryReaderStatus.subscriptionRequired,
      lockedPages: lockedPages,
      firstLockedPageIndex: firstLockedIndex,
    ));
  }

  void clearSubscriptionRequired() {
    _subscriptionRequiredDetected = false;
    emit(state.copyWith(
      status: StoryReaderStatus.ready,
      lockedPages: {},
      firstLockedPageIndex: null,
    ));
  }

  @override
  Future<void> close() {
    _audioPositionSub?.cancel();
    return super.close();
  }
}