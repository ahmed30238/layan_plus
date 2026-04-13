import '../login/model/login_model.dart';

enum AuthStepType {
  none,
  otpVerification,
  emailVerification,
  profileSelection,
  subscriptionRequired,
}

enum AuthStatus {
  success,
  invalidCredentials,
  requiresAdditionalStep,
  error,
}

class AuthResult {
  final AuthStatus status;
  final String? message;
  final ParentLoginModel? loginData;
  final AuthStepType nextStep;
  final String? nextStepData;
  final int? childId;
  final String? verificationType;

  AuthResult({
    required this.status,
    this.message,
    this.loginData,
    this.nextStep = AuthStepType.none,
    this.nextStepData,
    this.childId,
    this.verificationType,
  });

  factory AuthResult.success(ParentLoginModel data) => AuthResult(
        status: AuthStatus.success,
        loginData: data,
      );

  factory AuthResult.requiresOtp({String? phone, String? type}) => AuthResult(
        status: AuthStatus.requiresAdditionalStep,
        nextStep: AuthStepType.otpVerification,
        nextStepData: phone,
        verificationType: type,
      );

  factory AuthResult.requiresEmailVerification() => AuthResult(
        status: AuthStatus.requiresAdditionalStep,
        nextStep: AuthStepType.emailVerification,
      );

  factory AuthResult.requiresProfileSelection({int? childId}) => AuthResult(
        status: AuthStatus.requiresAdditionalStep,
        nextStep: AuthStepType.profileSelection,
        childId: childId,
      );

  factory AuthResult.requiresSubscription() => AuthResult(
        status: AuthStatus.requiresAdditionalStep,
        nextStep: AuthStepType.subscriptionRequired,
      );

  factory AuthResult.invalidCredentials({String? message}) => AuthResult(
        status: AuthStatus.invalidCredentials,
        message: message ?? 'البريد الإلكتروني أو كلمة المرور غير صحيحة',
      );

  factory AuthResult.error({String? message}) => AuthResult(
        status: AuthStatus.error,
        message: message ?? 'حدث خطأ غير متوقع',
      );

  static AuthResult fromApiResponse(Map<String, dynamic>? data) {
    if (data == null) {
      return AuthResult.error(message: 'استجابة غير صالحة');
    }

    final access = data['access'] as String?;
    final message = data['message'] as String?;
    final detail = data['detail'] as String?;
    final nonFieldErrors = data['non_field_errors'];
    final requiresVerification = data['requires_verification'] as bool? ?? false;
    final verificationType = data['verification_type'] as String?;
    final phone = data['phone'] as String?;
    final childId = data['default_child_id'] as int?;
    final requiresSubscription = data['requires_subscription'] as bool? ?? false;

    if (access != null && access.isNotEmpty) {
      final loginData = ParentLoginModel.fromJson(data);
      
      if (requiresVerification) {
        if (verificationType == 'otp') {
          return AuthResult.requiresOtp(phone: phone, type: verificationType);
        } else if (verificationType == 'email') {
          return AuthResult.requiresEmailVerification();
        }
      }

      if (childId == null && (loginData.user?.childrenCount ?? 0) > 0) {
        return AuthResult.requiresProfileSelection(childId: childId);
      }

      if (requiresSubscription) {
        return AuthResult.requiresSubscription();
      }

      return AuthResult.success(loginData);
    }

    String? errorMsg = message ?? detail;
    if (errorMsg == null && nonFieldErrors != null) {
      if (nonFieldErrors is List && nonFieldErrors.isNotEmpty) {
        errorMsg = nonFieldErrors.first.toString();
      }
    }

    if (errorMsg != null) {
      if (errorMsg.contains('مستخدم') || errorMsg.contains('كلمة المرور') || errorMsg.contains('credentials')) {
        return AuthResult.invalidCredentials(message: errorMsg);
      }
    }

    return AuthResult.invalidCredentials(message: errorMsg ?? 'البريد الإلكتروني أو كلمة المرور غير صحيحة');
  }
}