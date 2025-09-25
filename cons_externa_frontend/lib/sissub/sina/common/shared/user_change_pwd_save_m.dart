class UserChangePwdSaveRequest {
  String changeCode;
  String password;
  String passwordRep;

  UserChangePwdSaveRequest(
      {required this.changeCode,
      required this.password,
      required this.passwordRep});

  // now create converter

  factory UserChangePwdSaveRequest.fromJson(Map<String, dynamic> responseData) {
    return UserChangePwdSaveRequest(
        changeCode: responseData['chageCode'],
        password: responseData['password'],
        passwordRep: responseData['passwordRep']);
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'codigo': changeCode.trim(),
      'password': password.trim(),
      'passwordRep': passwordRep.trim()
    };
    return map;
  }
}
