import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/profile/repo/get_profile_repo.dart';
import 'package:layan_plus/features/profile/model/get_profile_model.dart';
import 'package:layan_plus/features/parent_dashboard/repo/update_profile_settings_repo.dart';
import 'package:layan_plus/features/parent_dashboard/model/update_profile_settings_model.dart';
import 'package:layan_plus/core/helper_methods/helper_methods.dart';
import 'dart:developer';
import 'package:dio/dio.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final GetProfileModel profile;
  ProfileLoaded(this.profile);
}

class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}

class ProfileUpdating extends ProfileState {}

class ProfileUpdated extends ProfileState {
  final UpdateProfileSettingsModel? data;
  ProfileUpdated(this.data);
}

class ProfileUpdateError extends ProfileState {
  final String message;
  ProfileUpdateError(this.message);
}

class ProfileCubit extends Cubit<ProfileState> {
  GetProfileModel? _profile;
  GetProfileModel? get profile => _profile;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  ProfileCubit() : super(ProfileInitial());

  Future<void> loadProfile() async {
    emit(ProfileLoading());
    try {
      _profile = await GetProfileRepo.getProfile();
      emit(ProfileLoaded(_profile!));
    } on DioException catch (e) {
      _errorMessage = parseDioError(e);
      emit(ProfileError(_errorMessage ?? 'Failed to load profile'));
    } catch (e, stack) {
      log('Unexpected error during loadProfile', error: e, stackTrace: stack);
      emit(ProfileError('حدث خطأ غير متوقع'));
    }
  }

  Future<void> updateProfile({
    required String firstName,
    required String lastName,
  }) async {
    final currentState = state;
    if (currentState is ProfileLoaded) {
      emit(ProfileUpdating());
      try {
        final result = await UpdateProfileSettingsRepo.updateProfileSettings(
          language: 'ar',
          notificationsEnabled: true,
        );
        _profile = GetProfileModel(
          id: _profile?.id,
          username: _profile?.username,
          email: _profile?.email,
          firstName: firstName.isNotEmpty ? firstName : _profile?.firstName,
          lastName: lastName.isNotEmpty ? lastName : _profile?.lastName,
          avatar: _profile?.avatar,
          role: _profile?.role,
        );
        emit(ProfileUpdated(result));
        emit(ProfileLoaded(_profile!));
      } on DioException catch (e) {
        _errorMessage = parseDioError(e);
        emit(ProfileUpdateError(_errorMessage ?? 'Failed to update profile'));
        emit(ProfileLoaded(_profile!));
      } catch (e, stack) {
        log(
          'Unexpected error during updateProfile',
          error: e,
          stackTrace: stack,
        );
        emit(ProfileUpdateError('حدث خطأ غير متوقع'));
        emit(ProfileLoaded(_profile!));
      }
    }
  }
}
