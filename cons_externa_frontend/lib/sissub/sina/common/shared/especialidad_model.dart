class EspecialidadM {
  int id;
  String nombre;
  String codigo;
  bool isSelected;

  EspecialidadM(
      {required this.id,
      required this.nombre,
      required this.codigo,
      required this.isSelected});

  factory EspecialidadM.fromJson(Map<String, dynamic> responseData) {
    return EspecialidadM(
        id: responseData['Id'],
        nombre: responseData['Nombre'] ?? '',
        codigo: responseData['Codigo'] ?? '',
        isSelected: false);
  }
}
