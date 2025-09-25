class UserToken {
  final String accessToken;
  final int tokenType;
  final int expiresIn;
  final String refreshToken;

  UserToken(
      {required this.accessToken,
      required this.tokenType,
      required this.expiresIn,
      required this.refreshToken});

  factory UserToken.fromJson(Map<String, dynamic> responseData) {
    return UserToken(
      accessToken: responseData['access_token'],
      tokenType: responseData['token_type'],
      expiresIn: int.parse(responseData["expires_in"]),
      refreshToken: responseData['refresh_token'],
    );
  }
}
