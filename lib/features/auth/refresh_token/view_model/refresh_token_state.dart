// refresh_token_state.dart

part of 'refresh_token_cubit.dart';

abstract class RefreshTokenState {}

class RefreshTokenInitialState extends RefreshTokenState {}

class RefreshTokenLoadingState extends RefreshTokenState {}

class RefreshTokenSuccessState extends RefreshTokenState {}

class RefreshTokenErrorState extends RefreshTokenState {}