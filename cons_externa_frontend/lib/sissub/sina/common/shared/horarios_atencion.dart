class HorariosM {
  int id;
  int medicoId;
  String nombreMedico;
  String descripcion;
  bool isSelected;
  int especialidad;

  HorariosM(
      {required this.id,
      required this.medicoId,
      required this.nombreMedico,
      required this.descripcion,
      required this.isSelected,
      required this.especialidad});

  factory HorariosM.fromJson(Map<String, dynamic> responseData) {
    return HorariosM(
        id: responseData['Id'],
        medicoId: responseData['Id'],
        nombreMedico: responseData['PersonaDesc'] ?? '',
        descripcion: responseData['Descripcion'] ?? '',
        especialidad: responseData['EspecialidadId'] ?? 0,
        isSelected: false);
  }
}
