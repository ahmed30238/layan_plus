import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helper_methods/helper_methods.dart';
import '../models/get_podcast_episode_player_model.dart';
import '../models/get_podcast_episodes_model.dart';
import '../models/get_podcast_latest_episode_model.dart';
import '../models/get_podcast_list_model.dart';
import '../models/get_podcast_resume_model.dart';
import '../models/get_podcasts_retrieve_model.dart';
import '../models/post_podcast_progress_model.dart';
import '../repo/podcasr_episodes_repo.dart';
import '../repo/podcast_episode_player_repo.dart';
import '../repo/podcast_latest_episode_repo.dart';
import '../repo/podcast_list_repo.dart';
import '../repo/podcast_resume_repo.dart';
import '../repo/podcast_retrieve_repo.dart';
import '../repo/post_podcast_progress_repo.dart';
import 'podcast_state.dart';

class PodcastCubit extends Cubit<PodcastState> {
  PodcastCubit() : super(PodcastInitial());

  /////////// Podcast List

  GetPodcastListModel? podcastListModel;
  String? podcastListError;

  Future<void> getPodcastList() async {
    emit(PodcastListLoadingState());
    try {
      final data = await PodcastListRepo.getPodcastList();
      podcastListModel = data;
      emit(PodcastListSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during getPodcastList', error: e, stackTrace: stack);
      podcastListError = parseDioError(e);
      emit(PodcastListErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getPodcastList',
        error: e,
        stackTrace: stack,
      );
      podcastListError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PodcastListErrorState());
    }
  }

  /////////// Podcast Retrieve

  GetPodcastRetrieveModel? podcastRetrieveModel;
  String? podcastRetrieveError;

  Future<void> getPodcastRetrieve({required String podcastId}) async {
    emit(PodcastRetrieveLoadingState());
    try {
      final data = await PodcastRetrieveRepo.getPodcastRetrieve(
        podcastId: podcastId,
      );
      podcastRetrieveModel = data;
      emit(PodcastRetrieveSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getPodcastRetrieve',
        error: e,
        stackTrace: stack,
      );
      podcastRetrieveError = parseDioError(e);
      emit(PodcastRetrieveErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getPodcastRetrieve',
        error: e,
        stackTrace: stack,
      );
      podcastRetrieveError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PodcastRetrieveErrorState());
    }
  }

  /////////// Podcast Episodes

  List<GetPodcastEpisodesModel>? podcastEpisodesList;
  String? podcastEpisodesError;

  Future<void> getPodcastEpisodes({required String podcastId}) async {
    emit(PodcastEpisodesLoadingState());
    try {
      final data = await PodcastEpisodesRepo.getPodcastEpisodes(
        podcastId: podcastId,
      );
      podcastEpisodesList = data;
      emit(PodcastEpisodesSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getPodcastEpisodes',
        error: e,
        stackTrace: stack,
      );
      podcastEpisodesError = parseDioError(e);
      emit(PodcastEpisodesErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getPodcastEpisodes',
        error: e,
        stackTrace: stack,
      );
      podcastEpisodesError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PodcastEpisodesErrorState());
    }
  }

  /////////// Podcast Latest Episode

  List<GetPodcastLatestEpisodeModel>? podcastLatestEpisodeList;
  String? podcastLatestEpisodeError;

  Future<void> getPodcastLatestEpisode() async {
    emit(PodcastLatestEpisodeLoadingState());
    try {
      final data = await PodcastLatestEpisodeRepo.getPodcastLatestEpisode();
      podcastLatestEpisodeList = data;
      emit(PodcastLatestEpisodeSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getPodcastLatestEpisode',
        error: e,
        stackTrace: stack,
      );
      podcastLatestEpisodeError = parseDioError(e);
      emit(PodcastLatestEpisodeErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getPodcastLatestEpisode',
        error: e,
        stackTrace: stack,
      );
      podcastLatestEpisodeError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PodcastLatestEpisodeErrorState());
    }
  }

  /////////// Podcast Episode Player

  GetPodcastEpisodePlayerModel? podcastEpisodePlayerModel;
  String? podcastEpisodePlayerError;

  Future<void> getPodcastEpisodePlayer({
    required String episodeId,
    required String podcastId,
  }) async {
    emit(PodcastEpisodePlayerLoadingState());
    try {
      final data = await PodcastEpisodePlayerRepo.getPodcastEpisodePlayer(
        episodeId: episodeId,
        podcastId: podcastId,
      );
      podcastEpisodePlayerModel = data;
      emit(PodcastEpisodePlayerSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getPodcastEpisodePlayer',
        error: e,
        stackTrace: stack,
      );
      podcastEpisodePlayerError = parseDioError(e);
      emit(PodcastEpisodePlayerErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getPodcastEpisodePlayer',
        error: e,
        stackTrace: stack,
      );
      podcastEpisodePlayerError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PodcastEpisodePlayerErrorState());
    }
  }

  /////////// Podcast Resume

  GetPodcastResumeModel? podcastResumeModel;
  String? podcastResumeError;

  Future<void> getPodcastResume({required String podcastId}) async {
    emit(PodcastResumeLoadingState());
    try {
      final data = await PodcastResumeRepo.getPodcastResume(
        podcastId: podcastId,
      );
      podcastResumeModel = data;
      emit(PodcastResumeSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during getPodcastResume', error: e, stackTrace: stack);
      podcastResumeError = parseDioError(e);
      emit(PodcastResumeErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getPodcastResume',
        error: e,
        stackTrace: stack,
      );
      podcastResumeError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PodcastResumeErrorState());
    }
  }

  /////////// Post Podcast Progress

  PostPodcastProgressModel? postPodcastProgressModel;
  String? postPodcastProgressError;

  Future<void> postPodcastProgress({
    required String episodeId,
    required int currentTime,
    required bool completed,
  }) async {
    emit(PostPodcastProgressLoadingState());
    try {
      final data = await PostPodcastProgressRepo.postPodcastProgress(
        episodeId: episodeId,
        currentTime: currentTime,
        completed: completed,
      );
      postPodcastProgressModel = data;
      emit(PostPodcastProgressSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during postPodcastProgress',
        error: e,
        stackTrace: stack,
      );
      postPodcastProgressError = parseDioError(e);
      emit(PostPodcastProgressErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during postPodcastProgress',
        error: e,
        stackTrace: stack,
      );
      postPodcastProgressError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PostPodcastProgressErrorState());
    }
  }
}
