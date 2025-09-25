class UserRecoveryRequestM {
  String userName;
  String fechaNac;

  UserRecoveryRequestM({required this.userName, required this.fechaNac});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'username': userName.trim(),
      'fechaNac': fechaNac.trim(),
      'formatDate': ''
    };
    return map;
  }
}
