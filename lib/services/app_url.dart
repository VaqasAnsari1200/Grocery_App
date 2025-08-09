

class AppUrl {

  static const String baseUrl = "https://api.rezood.com/api/";

  static const String loginApi = ' $baseUrl + auth/login/otp';
  static const String verifyOtpApi = ' $baseUrl + auth/login/otp/verify';
  static const String  constantApi = ' $baseUrl + user/constant';
  static const String refreshTokenApi = ' $baseUrl + auth/refresh-token' ;
  static const String  homeApi = baseUrl + 'user/home';
}