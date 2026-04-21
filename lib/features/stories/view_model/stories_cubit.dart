import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helper_methods/helper_methods.dart';
import '../models/get_stories_demo/get_stories_demo_model.dart';
import '../models/get_stories_demo_by_id_model/get_stories_demo_by_id_model.dart';
import '../models/get_stories_featured/get_stories_featured_model.dart';
import '../models/get_stories_free/get_stories_free_model.dart';
import '../models/get_stories_list/get_stories_list_model.dart';
import '../models/get_stories_paid/get_stories_paid_model.dart';
import '../models/get_stories_retrieve/get_stories_retrieve_model.dart';
import '../repos/stories_demo_by_id_repo.dart';
import '../repos/stories_demo_repo.dart';
import '../repos/stories_featured_repo.dart';
import '../repos/stories_free_repo.dart';
import '../repos/stories_list_repo.dart';
import '../repos/stories_paid_repo.dart';
import '../repos/stories_retrieve_repo.dart';
import 'stories_state.dart';

class StoriesCubit extends Cubit<StoriesState> {
  StoriesCubit() : super(StoriesInitial());

  // Stories List

  GetStoriesListModel? storiesListModel;
  String? storiesListError;

  Future<void> getStoriesList() async {
    emit(StoriesListLoadingState());
    try {
      final data = await StoriesListRepo.getStoriesList();
      storiesListModel = data;
      emit(StoriesListSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during getStoriesList', error: e, stackTrace: stack);
      storiesListError = parseDioError(e);
      emit(StoriesListErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getStoriesList',
        error: e,
        stackTrace: stack,
      );
      storiesListError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(StoriesListErrorState());
    }
  }

  /////////// Stories Demo

  List<GetStoriesDemoModel>? storiesDemoList;
  String? storiesDemoError;

  Future<void> getStoriesDemo() async {
    emit(StoriesDemoLoadingState());
    try {
      final data = await StoriesDemoRepo.getStoriesDemo();
      storiesDemoList = data;
      emit(StoriesDemoSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during getStoriesDemo', error: e, stackTrace: stack);
      storiesDemoError = parseDioError(e);
      emit(StoriesDemoErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getStoriesDemo',
        error: e,
        stackTrace: stack,
      );
      storiesDemoError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(StoriesDemoErrorState());
    }
  }

  /////////// Stories Demo By Id

  GetStoriesDemoByIdModel? storiesDemoByIdModel;
  String? storiesDemoByIdError;

  Future<void> getStoriesDemoById({required int storyDemoId}) async {
    emit(StoriesDemoByIdLoadingState());
    try {
      final data = await StoriesDemoByIdRepo.getStoriesDemoById(
        storyDemoId: storyDemoId,
      );
      storiesDemoByIdModel = data;
      emit(StoriesDemoByIdSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getStoriesDemoById',
        error: e,
        stackTrace: stack,
      );
      storiesDemoByIdError = parseDioError(e);
      emit(StoriesDemoByIdErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getStoriesDemoById',
        error: e,
        stackTrace: stack,
      );
      storiesDemoByIdError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(StoriesDemoByIdErrorState());
    }
  }

  /////////// Stories Featured

  List<GetStoriesFeaturedModel>? storiesFeaturedList;
  String? storiesFeaturedError;

  Future<void> getStoriesFeatured() async {
    emit(StoriesFeaturedLoadingState());
    try {
      final data = await StoriesFeaturedRepo.getStoriesFeatured();
      storiesFeaturedList = data;
      emit(StoriesFeaturedSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getStoriesFeatured',
        error: e,
        stackTrace: stack,
      );
      storiesFeaturedError = parseDioError(e);
      emit(StoriesFeaturedErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getStoriesFeatured',
        error: e,
        stackTrace: stack,
      );
      storiesFeaturedError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(StoriesFeaturedErrorState());
    }
  }

  /////////// Stories Free

  List<GetStoriesFreeModel>? storiesFreeList;
  String? storiesFreeError;

  Future<void> getStoriesFree() async {
    emit(StoriesFreeLoadingState());
    try {
      final data = await StoriesFreeRepo.getStoriesFree();
      storiesFreeList = data;
      emit(StoriesFreeSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during getStoriesFree', error: e, stackTrace: stack);
      storiesFreeError = parseDioError(e);
      emit(StoriesFreeErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getStoriesFree',
        error: e,
        stackTrace: stack,
      );
      storiesFreeError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(StoriesFreeErrorState());
    }
  }

  /////////// Stories Paid

  List<GetStoriesPaidModel>? storiesPaidList;
  String? storiesPaidError;

  Future<void> getStoriesPaid() async {
    emit(StoriesPaidLoadingState());
    try {
      final data = await StoriesPaidRepo.getStoriesPaid();
      storiesPaidList = data;
      emit(StoriesPaidSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during getStoriesPaid', error: e, stackTrace: stack);
      storiesPaidError = parseDioError(e);
      emit(StoriesPaidErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getStoriesPaid',
        error: e,
        stackTrace: stack,
      );
      storiesPaidError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(StoriesPaidErrorState());
    }
  }

  /////////// Stories Retrieve

  GetStoriesRetrieveModel? storiesRetrieveModel;
  String? storiesRetrieveError;
  int? storiesRetrieveStatusCode;

  Future<void> getStoriesRetrieve({required String storyId}) async {
    emit(StoriesRetrieveLoadingState());
    try {
      final data = await StoriesRetrieveRepo.getStoriesRetrieve(
        storyId: storyId,
      );
      storiesRetrieveModel = data;
      emit(StoriesRetrieveSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getStoriesRetrieve',
        error: e,
        stackTrace: stack,
      );
      storiesRetrieveError = parseDioError(e);
      storiesRetrieveStatusCode = e.response?.statusCode;
      emit(StoriesRetrieveErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getStoriesRetrieve',
        error: e,
        stackTrace: stack,
      );
      storiesRetrieveError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(StoriesRetrieveErrorState());
    }
  }

  bool isSubscriptionError(String? errorMessage) {
    if (errorMessage == null) return false;
    final lower = errorMessage.toLowerCase();
    return lower.contains('subscription') ||
        lower.contains('اشتراك') ||
        lower.contains('paid') ||
        lower.contains('403') ||
        lower.contains('permission') ||
        lower.contains('صلاحية') ||
        lower.contains('not subscribed') ||
        lower.contains('غير مشترك') ||
        lower.contains('requires subscription') ||
        lower.contains('يتطلب اشتراك');
  }

  bool isSubscriptionRequiredByStatusCode() {
    return storiesRetrieveStatusCode == 403;
  }
}
