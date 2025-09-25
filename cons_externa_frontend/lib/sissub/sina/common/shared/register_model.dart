class RegisterModel {
  String docIdentidad;
  String matricula;
  String celuar;
  String fechaNac;
  String? userName;
  String password;
  String rePassword;

  RegisterModel(
      {required this.docIdentidad,
      required this.matricula,
      required this.celuar,
      required this.fechaNac,
      this.userName,
      required this.password,
      required this.rePassword});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'DocIdentidad': docIdentidad.trim(),
      'Matricula': matricula.trim(),
      'Celular': celuar.trim(),
      'FechaNac': fechaNac.trim(),
      'Username': '',
      'Password': password.trim(),
      'RePassword': rePassword.trim()
    };

    return map;
  }
}
