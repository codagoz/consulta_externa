class SugerenciaMessageM {
  String subject;
  String body;
  SugerenciaMessageM({required this.subject, required this.body});
  SugerenciaMessageM.C2({required this.subject, required this.body});

  // now create converter

  factory SugerenciaMessageM.fromJson(Map<String, dynamic> responseData) {
    return SugerenciaMessageM.C2(
        subject: responseData['subject'] ?? "0",
        body: responseData['body'] ?? "");
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'subject': subject.toString(),
      'body': body.toString()
    };
    return map;
  }
}
