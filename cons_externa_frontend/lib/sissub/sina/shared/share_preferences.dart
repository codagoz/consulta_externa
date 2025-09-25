import 'package:shared_preferences/shared_preferences.dart';

import '../common/shared/user_model.dart';

class UserPreferences {
  Future<bool> saveUser(UserResponse user) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.setString('userId', user.userId);
    prefs.setString('userName', user.userName);
    prefs.setString('accesToken', user.accesToken);
    prefs.setString('tokenType', user.tokenType);
    prefs.setInt('expiresIn', user.expiresIn);

    return true;
  }

  Future<UserResponse> getUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? accesToken = prefs.getString('accesToken');
    String? tokenType = prefs.getString("tokenType");
    int? expiresIn = prefs.getInt('expiresIn');

    return UserResponse(
        userId: userId ?? '',
        userName: userName ?? '',
        accesToken: accesToken ?? '',
        tokenType: tokenType ?? '',
        expiresIn: expiresIn ?? 0);
  }

  void removeUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.remove('userId');
    prefs.remove('userName');
    prefs.remove('accesToken');
    prefs.remove('tokenType');
    prefs.remove('expiresIn');
  }

  Future<String?> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    return token;
  }
}
