class UserResponse {
  String userId;
  String userName;
  String accesToken;
  String tokenType;
  int expiresIn;

  UserResponse(
      {required this.userId,
      required this.userName,
      required this.accesToken,
      required this.tokenType,
      required this.expiresIn});

  // now create converter

  factory UserResponse.fromJson(Map<String, dynamic> responseData) {
    return UserResponse(
      userId: responseData['userId'],
      userName: responseData['userName'],
      accesToken: responseData['access_token'],
      tokenType: responseData['token_type'],
      expiresIn: responseData['expires_in'],
    );
  }
}

class UserRequest {
  String userName;
  String password;
  String granttype;
  String accessType;

  UserRequest({
    required this.userName,
    required this.password,
    required this.granttype,
    required this.accessType,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'username': userName.trim(),
      'password': password.trim(),
      'grant_type': granttype.trim(),
      'accessType': accessType.trim(),
    };

    return map;
  }
}
