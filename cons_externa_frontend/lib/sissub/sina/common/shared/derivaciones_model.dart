import 'detalle_derivacion_model.dart';

class DerivacionM {
  int id;
  int? pacienteId;
  late DateTime fechaOrdenMedico;
  late String diagnostico;
  int? proveedor;
  String? proveedorDesc;
  int estadoId;
  String estadoDesc;
  bool isSelected;
  List<DetalleDerivacionM> detalle = List.empty(growable: true);

  DerivacionM(
      {required this.id,
      this.pacienteId,
      required this.fechaOrdenMedico,
      required this.diagnostico,
      this.proveedor,
      this.proveedorDesc,
      required this.estadoId,
      required this.estadoDesc,
      required this.isSelected});

  factory DerivacionM.fromJson(Map<String, dynamic> responseData) {
    return DerivacionM(
        id: responseData['Id'],
        pacienteId: responseData['PacienteId'],
        fechaOrdenMedico: DateTime.parse(responseData['FechaOrdenMedico']),
        diagnostico: responseData['Diagnostico'],
        proveedor: responseData['ProveedorId'] ?? 0,
        proveedorDesc: responseData['ProveedorDesc'] ?? '',
        estadoId: responseData['EstadoId'] ?? 0,
        estadoDesc: responseData['EstadoDesc'] ?? '',
        isSelected: false);
  }
}
