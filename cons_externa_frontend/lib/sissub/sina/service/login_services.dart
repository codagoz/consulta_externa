import 'dart:convert';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/model/message/message_string_m.dart';
import 'package:http/http.dart' as http;
import '../common/shared/register_model.dart';
import '../common/shared/user_change_pwd_save_m.dart';
import '../common/shared/user_model.dart';
import '../common/shared/user_recovery_request_m.dart';
import '../token/LoginUrl.dart';

class LoginServices {
  static final LoginServices _instance = LoginServices._internal();

  // using a factory is important
  // because it promises to return _an_ object of this type
  // but it doesn't promise to make a new one.
  factory LoginServices() {
    return _instance;
  }
  // This named constructor is the "real" constructor
  // It'll be called exactly once, by the static property assignment above
  // it's also private, so it can only be called in this class
  LoginServices._internal() {
    // initialization logic
  }
  Future<UserResponse> login(UserRequest requestModel) async {
    var body = requestModel.toJson();

    final response = await http.post(Uri.parse(LoginUrl.login),
        body: body, encoding: Encoding.getByName("utf-8"));

    if (response.statusCode == 200) {
      return UserResponse.fromJson(
        json.decode(response.body),
      );
    } else if (response.statusCode == 404) {
      // return Future.error(response.body);
      throw Exception("No se pudó conectar al servidor");
    } else {
      throw Exception(response.body);
    }
  }

  Future<String> registrarUsuario(RegisterModel requestModel) async {
    // Map<String, String> herders = {
    //   "Content-Type": "application/x-www-form-urlencoded"
    // };

    var body = requestModel.toJson();
    final response = await http.post(Uri.parse(LoginUrl.register),
        body: body, encoding: Encoding.getByName("utf-8"));

    if (response.statusCode == 200) {
      var datos = jsonDecode(response.body);
      var typeMessage = datos['Type'];
      if (typeMessage == MessageInfo.errorMessage) {
        throw Exception(datos['Message']);
      }
      return datos['Message'];
    } else {
      throw Exception(response.body);
    }
  }

  Future<MessageStringM> sendCodeCellphone(
      UserRecoveryRequestM requestModel) async {
    // Map<String, String> herders = {
    //   "Content-Type": "application/x-www-form-urlencoded"
    // };

    var body = requestModel.toJson();
    final response = await http.post(
        Uri.parse(LoginUrl.sendRecoveryCellPhoneCode),
        body: body,
        encoding: Encoding.getByName("utf-8"));
    if (response.statusCode == 200) {
      var datos = MessageStringM.fromJson(json.decode(response.body));
      var typeMessage = datos.typeMsg;
      if (typeMessage == MessageInfo.errorMessage) {
        throw Exception(datos.message);
      }
      return datos;
    } else {
      throw Exception(response.body);
    }
  }

  Future<MessageStringM> recuperarContrasenia(
      UserChangePwdSaveRequest requestModel) async {
    var body = requestModel.toJson();
    final response = await http.post(Uri.parse(LoginUrl.recuperarClaveSave),
        body: body, encoding: Encoding.getByName("utf-8"));

    if (response.statusCode == 200) {
      var datos = MessageStringM.fromJson(json.decode(response.body));
      var typeMessage = datos.typeMsg;
      if (typeMessage == MessageInfo.errorMessage) {
        throw Exception(datos.message);
      }
      return datos;
    } else {
      throw Exception(response.body);
    }
  }
}
