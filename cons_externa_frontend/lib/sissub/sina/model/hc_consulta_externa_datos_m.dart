import 'package:consulta_externa/sissub/sina/model/clasificador_det_m.dart';
import 'package:json_annotation/json_annotation.dart';
part 'hc_consulta_externa_datos_m.g.dart';

@JsonSerializable()
class HcConsultaExternaDatosM {
  static const motivoConsultaCodigo = "motivoConsulta";
  static const diagnosticoCodigo = "diagnostico";
  static const recomendacionesCodigo = "recomendaciones";
  static const examenFisicoCodigo = "examenFisico";
  static const tratamientoCodigo = "tratamiento";
  static const observacionesCodigo = "examenFisico";
  String motivoConsulta = "";

  String examenFisico = "";

  String diagnosticoExt = "";

  String tratamiento = "";

  String recomendaciones = "";

  String observaciones = "";
  HcConsultaExternaDatosM() {}

  HcConsultaExternaDatosM.empty();

  HcConsultaExternaDatosM.fromMapJson(List<dynamic>? json) {}

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.HcConsultaExternaDatosM
  factory HcConsultaExternaDatosM.fromJson(Map<String, dynamic> json) =>
      _$HcConsultaExternaDatosMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcConsultaExternaDatosMToJson(this);
}
