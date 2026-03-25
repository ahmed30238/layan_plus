class EndPoints {
  EndPoints._();

  static const login = "users/auth/login/";

  static String geideaData({required String key}) => "setting?key=$key";
  static const register = "register";
  static const getPrograms = "programs?status=published";
}
