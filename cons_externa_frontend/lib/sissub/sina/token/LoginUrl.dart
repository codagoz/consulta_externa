import 'base_url.dart';

class LoginUrl {
  static String baseUrl = BaseUrl().baseUrl;
  static String login = '$baseUrl/api/token';
  static String register = '$baseUrl/api/AseguradoTks/RegistrarAsegurado';
  static String sendRecoveryCellPhoneCode =
      '$baseUrl/api/SistemaTks/RecuperarClaveSendCellPhoneCode';
  static String recuperarClaveSave =
      '$baseUrl/api/SistemaTks/RecuperarClaveSavePassword';
  static String sugerencias = '$baseUrl/api/SistemaTks/Sugerencias';
  static String forgotPassword = '$baseUrl/api/forgot_password';
  static String getMyAvatar = '$baseUrl/api/SistemaTks/GetMiAvatar';
}
