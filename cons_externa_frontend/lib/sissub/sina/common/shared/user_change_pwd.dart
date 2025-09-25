class UserChangePwdResponse {
  String changeCode;
  String password;

  UserChangePwdResponse({required this.changeCode, required this.password});

  // now create converter

  factory UserChangePwdResponse.fromJson(Map<String, dynamic> responseData) {
    return UserChangePwdResponse(
        changeCode: responseData['chageCode'],
        password: responseData['password']);
  }
}
