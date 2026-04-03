import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/helper_methods/helper_methods.dart';
import '../adventures_models/get_adventures_list_model.dart';
import '../adventures_models/get_adventures_retrieve_model.dart';
import '../adventures_models/get_adventures_stories_model.dart';
import '../repo/get_adventure_list_repo.dart';
import '../repo/get_adventure_retrieve_repo.dart';
import '../repo/get_adventure_stories.dart';
import 'adventures_state.dart';

class AdventuresCubit extends Cubit<AdventuresState> {
  AdventuresCubit() : super(AdventuresInitial());

  /////////// Adventures List

  GetAdventuresListModel? adventuresListModel;
  String? adventuresListError;

  Future<void> getAdventuresList() async {
    emit(AdventuresListLoadingState());
    try {
      final data = await AdventuresListRepo.getAdventuresList();
      adventuresListModel = data;
      emit(AdventuresListSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getAdventuresList',
        error: e,
        stackTrace: stack,
      );
      adventuresListError = parseDioError(e);
      emit(AdventuresListErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getAdventuresList',
        error: e,
        stackTrace: stack,
      );
      adventuresListError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(AdventuresListErrorState());
    }
  }

  /////////// Adventure Retrieve

  GetAdventuresRetrieveModel? adventureRetrieveModel;
  String? adventureRetrieveError;

  Future<void> getAdventureRetrieve({required int adventureId}) async {
    emit(AdventureRetrieveLoadingState());
    try {
      final data = await AdventuresRetrieveRepo.getAdventureRetrieve(
        adventureId: adventureId,
      );
      adventureRetrieveModel = data;
      emit(AdventureRetrieveSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getAdventureRetrieve',
        error: e,
        stackTrace: stack,
      );
      adventureRetrieveError = parseDioError(e);
      emit(AdventureRetrieveErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getAdventureRetrieve',
        error: e,
        stackTrace: stack,
      );
      adventureRetrieveError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(AdventureRetrieveErrorState());
    }
  }

  /////////// Adventure Stories

  List<GetAdventuresStoriesModel>? adventureStoriesList;
  String? adventureStoriesError;

  Future<void> getAdventureStories({required int adventureId}) async {
    emit(AdventureStoriesLoadingState());
    try {
      final data = await AdventuresStoriesRepo.getAdventureStories(
        adventureId: adventureId,
      );
      adventureStoriesList = data;
      emit(AdventureStoriesSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getAdventureStories',
        error: e,
        stackTrace: stack,
      );
      adventureStoriesError = parseDioError(e);
      emit(AdventureStoriesErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getAdventureStories',
        error: e,
        stackTrace: stack,
      );
      adventureStoriesError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(AdventureStoriesErrorState());
    }
  }
}