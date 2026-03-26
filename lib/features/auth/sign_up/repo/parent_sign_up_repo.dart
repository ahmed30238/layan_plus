import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/parent_sign_up_model.dart';

class ParentSignUpRepo {
  static Future<ParentSignUpModel> parentSignUp({
    required String email,
    required String username,
    required String password,
    required String passwordConfirm,
    required String firstName,
    required String lastName,
  }) async {
    final map = {
      "email": email,
      "username": username,
      "password": password,
      "password_confirm": passwordConfirm,
      "first_name": firstName,
      "last_name": lastName,
    };

    final response = await NetworkCall().post(
      path: EndPoints.parentSignUp,
      data: map,
    );

    log('ParentSignUp payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = ParentSignUpModel.fromJson(data);
    log('ParentSignUp response user: ${model.user?.firstName}');
    return model;
  }
}

class ParentSignUpModelData {
  final String email;
  final String username;
  final String password;
  final String passwordConfirm;
  final String firstName;
  final String lastName;

  const ParentSignUpModelData({
    required this.email,
    required this.username,
    required this.password,
    required this.passwordConfirm,
    required this.firstName,
    required this.lastName,
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "username": username,
      "password": password,
      "password_confirm": passwordConfirm,
      "first_name": firstName,
      "last_name": lastName,
    };
  }
}
