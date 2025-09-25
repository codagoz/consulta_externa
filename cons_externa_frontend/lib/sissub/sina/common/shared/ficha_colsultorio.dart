class FichaConsultorioM {
  int id;
  DateTime fechaHoraAtencion;
  int horaInicioConsultaId;
  int numero;
  String? pacienteDesc;

  FichaConsultorioM(
      {required this.id,
      required this.numero,
      required this.fechaHoraAtencion,
      required this.horaInicioConsultaId,
      required this.pacienteDesc});

  factory FichaConsultorioM.fromJson(Map<String, dynamic> responseData) {
    return FichaConsultorioM(
        id: responseData['Id'],
        numero: responseData['Numero'],
        fechaHoraAtencion: DateTime.parse(responseData['FechaHoraAtencion']),
        horaInicioConsultaId: responseData['HorarioConsultaId'] ?? '',
        pacienteDesc: responseData['PacienteDesc']);
  }
}
