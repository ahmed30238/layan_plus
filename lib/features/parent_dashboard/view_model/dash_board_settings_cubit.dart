import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/parent_dashboard/model/change_password_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/get_subscription_status_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/get_subscription_usage_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/profile_settings_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/track_audio_play_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/track_story_read_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/update_profile_settings_model.dart';
import 'package:layan_plus/features/subscription_plan_page/model/get_current_subscription_model.dart';
import 'package:layan_plus/features/parent_dashboard/repo/change_password_repo.dart';
import 'package:layan_plus/features/parent_dashboard/repo/get_subscription_status_repo.dart';
import 'package:layan_plus/features/parent_dashboard/repo/profile_settings_repo.dart';
import 'package:layan_plus/features/parent_dashboard/repo/track_audio_play_repo.dart';
import 'package:layan_plus/features/parent_dashboard/repo/track_story_read_repo.dart';
import 'package:layan_plus/features/parent_dashboard/repo/update_profile_settings_repo.dart';
import 'package:layan_plus/features/subscription_plan_page/repo/get_current_subscription_repo.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/alerts_schedule_cubit.dart';
import '../../../core/helper_methods/helper_methods.dart';
import '../../profile/repo/get_profile_repo.dart';
import '../../profile/model/get_profile_model.dart';
import '../repo/get_subscription_usage.dart';
import '../view/widgets/alerts_page.dart';
import '../view/widgets/security_page.dart';
import '../view/widgets/settings_profile_form.dart';
import '../view/widgets/subscription_page.dart';
import 'dash_board_settings_state.dart';

class DashBoardSettingsCubit extends Cubit<DashBoardSettingsState> {
  DashBoardSettingsCubit() : super(DashBoardSettingsInitial());

  int currentIndex = 0;

  final List<Widget> _dashBoardSettingPages = [
    ProfilePage(),
    ChangePasswordScreen(),
    SubscriptionPage(),
    BlocProvider(
      create: (context) => AlertsScheduleCubit(),
      child: AlertsSchedulePage(),
    ),
  ];

  Widget get dashBoardCurrentPage => _dashBoardSettingPages[currentIndex];

  void changeCurrentIndex(int index) {
    currentIndex = index;
    emit(ChangeCurrentIndexState());
  }

  /////////// Get Profile Settings

  ProfileSettingsModel? profileSettingsModel;
  String? profileSettingsError;

  Future<void> getProfileSettings() async {
    emit(ProfileSettingsLoadingState());
    try {
      final data = await ProfileSettingsRepo.getProfileSettings();
      profileSettingsModel = data;
      emit(ProfileSettingsSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getProfileSettings',
        error: e,
        stackTrace: stack,
      );
      profileSettingsError = parseDioError(e);
      emit(ProfileSettingsErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getProfileSettings',
        error: e,
        stackTrace: stack,
      );
      profileSettingsError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(ProfileSettingsErrorState());
    }
  }

  /////////// Get Profile

  GetProfileModel? getProfileModel;
  String? getProfileError;

  Future<void> getProfile() async {
    emit(GetProfileLoadingState());
    try {
      final data = await GetProfileRepo.getProfile();
      getProfileModel = data;
      emit(GetProfileSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during getProfile', error: e, stackTrace: stack);
      getProfileError = parseDioError(e);
      emit(GetProfileErrorState());
    } catch (e, stack) {
      log('Unexpected error during getProfile', error: e, stackTrace: stack);
      getProfileError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(GetProfileErrorState());
    }
  }

  /////////// Update Profile Settings

  UpdateProfileSettingsModel? updateProfileSettingsModel;
  String? updateProfileSettingsError;

  Future<void> updateProfileSettings({
    required String language,
    required bool notificationsEnabled,
  }) async {
    emit(UpdateProfileSettingsLoadingState());
    try {
      final data = await UpdateProfileSettingsRepo.updateProfileSettings(
        language: language,
        notificationsEnabled: notificationsEnabled,
      );
      updateProfileSettingsModel = data;
      emit(UpdateProfileSettingsSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during updateProfileSettings',
        error: e,
        stackTrace: stack,
      );
      updateProfileSettingsError = parseDioError(e);
      emit(UpdateProfileSettingsErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during updateProfileSettings',
        error: e,
        stackTrace: stack,
      );
      updateProfileSettingsError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(UpdateProfileSettingsErrorState());
    }
  }

  /////////// Change Password

  ChangePasswordModel? changePasswordModel;
  String? changePasswordError;

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirm,
  }) async {
    emit(ChangePasswordLoadingState());
    try {
      final data = await ChangePasswordRepo.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
        newPasswordConfirm: newPasswordConfirm,
      );
      changePasswordModel = data;
      emit(ChangePasswordSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during changePassword', error: e, stackTrace: stack);
      final responseData = e.response?.data;
      if (responseData is Map) {
        // Join all error messages from all fields into one string
        final messages = responseData.values
            .whereType<List>()
            .expand((list) => list)
            .join('\n');
        if (messages.isNotEmpty) {
          changePasswordError = messages;
        } else {
          changePasswordError = parseDioError(e);
        }
      } else {
        changePasswordError = parseDioError(e);
      }
      emit(ChangePasswordErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during changePassword',
        error: e,
        stackTrace: stack,
      );
      changePasswordError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(ChangePasswordErrorState());
    }
  }

  /////////// Get Subscription Status

  GetSubscriptionStatusModel? getSubscriptionStatusModel;
  String? getSubscriptionStatusError;

  /////////// Get Current Subscription

  GetCurrentSubscriptionModel? getCurrentSubscriptionModel;
  String? getCurrentSubscriptionError;

  Future<void> getSubscriptionStatus() async {
    emit(GetSubscriptionStatusLoadingState());
    try {
      final data = await GetSubscriptionStatusRepo.getSubscriptionStatus();
      getSubscriptionStatusModel = data;
      emit(GetSubscriptionStatusSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getSubscriptionStatus',
        error: e,
        stackTrace: stack,
      );
      getSubscriptionStatusError = parseDioError(e);
      emit(GetSubscriptionStatusErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getSubscriptionStatus',
        error: e,
        stackTrace: stack,
      );
      getSubscriptionStatusError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(GetSubscriptionStatusErrorState());
    }
  }

  /////////// Get Subscription Usage

  GetSubscriptionUsageModel? getSubscriptionUsageModel;
  String? getSubscriptionUsageError;

  Future<void> getSubscriptionUsage() async {
    emit(GetSubscriptionUsageLoadingState());
    try {
      final data = await GetSubscriptionUsageRepo.getSubscriptionUsage();
      getSubscriptionUsageModel = data;
      emit(GetSubscriptionUsageSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getSubscriptionUsage',
        error: e,
        stackTrace: stack,
      );
      getSubscriptionUsageError = parseDioError(e);
      emit(GetSubscriptionUsageErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getSubscriptionUsage',
        error: e,
        stackTrace: stack,
      );
      getSubscriptionUsageError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(GetSubscriptionUsageErrorState());
    }
  }

  /////////// Get Current Subscription

  Future<void> getCurrentSubscription() async {
    emit(GetSubscriptionStatusLoadingState()); // Reuse existing loading state
    try {
      final data = await CurrentSubscriptionRepo.getCurrentSubscription();
      getCurrentSubscriptionModel = data;
      emit(GetSubscriptionStatusSuccessState()); // Reuse existing success state
    } on DioException catch (e, stack) {
      log(
        'DioException during getCurrentSubscription',
        error: e,
        stackTrace: stack,
      );
      getCurrentSubscriptionError = parseDioError(e);
      emit(GetSubscriptionStatusErrorState()); // Reuse existing error state
    } catch (e, stack) {
      log(
        'Unexpected error during getCurrentSubscription',
        error: e,
        stackTrace: stack,
      );
      getCurrentSubscriptionError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(GetSubscriptionStatusErrorState()); // Reuse existing error state
    }
  }

  /////////// Track Audio Play

  TrackAudioPlayModel? trackAudioPlayModel;
  String? trackAudioPlayError;

  Future<void> trackAudioPlay({
    required String episodeId,
    required String childId,
  }) async {
    emit(TrackAudioPlayLoadingState());
    try {
      final data = await TrackAudioPlayRepo.trackAudioPlay(
        episodeId: episodeId,
        childId: childId,
      );
      trackAudioPlayModel = data;
      emit(TrackAudioPlaySuccessState());
    } on DioException catch (e, stack) {
      log('DioException during trackAudioPlay', error: e, stackTrace: stack);
      trackAudioPlayError = parseDioError(e);
      emit(TrackAudioPlayErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during trackAudioPlay',
        error: e,
        stackTrace: stack,
      );
      trackAudioPlayError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(TrackAudioPlayErrorState());
    }
  }

  /////////// Track Story Read

  TrackStoryReadModel? trackStoryReadModel;
  String? trackStoryReadError;

  Future<void> trackStoryRead({
    required String storyId,
    required String childId,
  }) async {
    emit(TrackStoryReadLoadingState());
    try {
      final data = await TrackStoryReadRepo.trackStoryRead(
        storyId: storyId,
        childId: childId,
      );
      trackStoryReadModel = data;
      emit(TrackStoryReadSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during trackStoryRead', error: e, stackTrace: stack);
      trackStoryReadError = parseDioError(e);
      emit(TrackStoryReadErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during trackStoryRead',
        error: e,
        stackTrace: stack,
      );
      trackStoryReadError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(TrackStoryReadErrorState());
    }
  }
}
