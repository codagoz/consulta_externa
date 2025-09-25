import 'dart:convert';

import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_tipo.dart';
import 'package:consulta_externa/sissub/sina/model/med_evolucion_clinica_diag_cie_m.dart';
import 'package:json_annotation/json_annotation.dart';
part 'hc_evol_clinica_save_m.g.dart';

@JsonSerializable()
class HcEvolClinicaSaveM extends HcEvolClinicaTipo {
  String? codigo = "";
  String? personaId = "";
  String? padreId;
  List<String>? padrePath;
  String? creadorId = "";
  String? creadorDesc = "";
  DateTime creadorFecha = DateTime.now();
  String? modificadorId;
  String? modificadorDesc;
  DateTime? modificadorFecha;

  HcEvolClinicaSaveM({
    required super.id,
    required this.codigo,
    required this.personaId,
    this.padreId,
    this.padrePath,
    required this.creadorId,
    required this.creadorDesc,
    required this.creadorFecha,
    this.modificadorId,
    this.modificadorDesc,
    this.modificadorFecha,
  });

  HcEvolClinicaSaveM.empty();

  /// Connect the generated [_$HcEvolClinicaSaveM] function to the `fromJson`
  /// factory.
  factory HcEvolClinicaSaveM.fromJson(Map<String, dynamic> json) =>
      _$HcEvolClinicaSaveMFromJson(json);

  /// Connect the generated [_$HcEvolClinicaSaveM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcEvolClinicaSaveMToJson(this);
}
