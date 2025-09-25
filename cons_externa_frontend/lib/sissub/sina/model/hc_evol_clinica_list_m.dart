import 'package:consulta_externa/sissub/sina/model/clasificador_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_tipo.dart';
import 'package:consulta_externa/sissub/sina/model/med_evolucion_clinica_diag_cie_m.dart';
import 'package:json_annotation/json_annotation.dart';
part 'hc_evol_clinica_list_m.g.dart';

@JsonSerializable()
class HcEvolClinicaListM extends HcEvolClinicaTipo {
  static const personaCodigo = "personaI";
  String? codigo = "";
  DateTime? fechaConsulta = DateTime.now().toUtc();
  String? personaId = "";
  String? padreId;
  List<String>? padrePath;
  String? cvCompraVentaDetId;
  late List<MedEvolucionClinicaDiagCieM> medEvolucionClinicaDignosticoCies =
      List.empty();
  String? creadorId = "";
  String? creadorDesc = "";
  DateTime creadorFecha = DateTime.now();
  String? modificadorId;
  String? modificadorDesc;
  DateTime? modificadorFecha;

  HcEvolClinicaListM({
    required super.id,
    required this.codigo,
    required this.fechaConsulta,
    required this.personaId,
    this.padreId,
    this.padrePath,
    this.cvCompraVentaDetId,
    required this.creadorId,
    required this.creadorDesc,
    required this.creadorFecha,
    this.modificadorId,
    this.modificadorDesc,
    this.modificadorFecha,
  });

  HcEvolClinicaListM.empty();

  /// Connect the generated [_$HcEvolClinicaListM] function to the `fromJson`
  /// factory.
  factory HcEvolClinicaListM.fromJson(Map<String, dynamic> json) =>
      _$HcEvolClinicaListMFromJson(json);

  /// Connect the generated [_$HcEvolClinicaListM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcEvolClinicaListMToJson(this);

  /// Connect the generated [_$HcEvolClinicaListM] function to the `toJson` method.
  Map<String, dynamic> toJsonList() => _$HcEvolClinicaListMToJson(this);
}
