class FichasM {
  int id;
  int numero;
  DateTime fechaHoraAtencion;
  int horarioConsultaId;
  String estadoDes;
  int idEstado;
  String? descripcion;
  bool isSelected;

  FichasM(
      {required this.id,
      required this.numero,
      required this.fechaHoraAtencion,
      required this.horarioConsultaId,
      required this.estadoDes,
      required this.idEstado,
      this.descripcion,
      required this.isSelected});

  factory FichasM.fromJson(Map<String, dynamic> responseData) {
    return FichasM(
        id: responseData['Id'],
        numero: responseData['Numero'],
        fechaHoraAtencion: DateTime.parse(responseData['FechaHoraAtencion']),
        horarioConsultaId: responseData['HorarioConsultaId'],
        estadoDes: responseData['EstadoDesc'] ?? '',
        descripcion: responseData['Descripcion'] ?? '',
        idEstado: responseData['EstadoId'] ?? 0,
        isSelected: false);
  }
}
