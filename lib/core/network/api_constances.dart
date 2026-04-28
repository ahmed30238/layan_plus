class ApiConstance {
  ApiConstance._();
  static const String apiUrl = "$baseUrl/api/";
  static const String baseUrl = "https://api.layanplus.com";
}

// https://hossam.mallahsoft.com/api
class NetworkConfig {
  static const int maxRetries = 5;
  static const Duration retryInitialDelay = Duration(seconds: 1);
  static const Duration retryMaxDelay = Duration(seconds: 5);
}

class Constants {
  Constants._();
  static const String phoneArgKey = 'phone_num';
  static const String verificationTypeArg = 'verification_type';
  static const String myProductCubitArg = 'myProductCubit';
  static const String productItemArg = 'productItem';
  static const String initialCatIdArg = 'initialCatId';
}
