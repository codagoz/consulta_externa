import 'dart:convert';

import 'package:consulta_externa/sissub/sina/model/clasificador_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_consulta_externa_datos_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_tipo.dart';
import 'package:consulta_externa/sissub/sina/model/persona_medico_dato_m.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/tokens/evol_clinica_tipo_consulta_tks.dart';
import 'package:sissub_commons/sissub/common/tokens/gen_tokens.dart';
import 'compra_venta_servicio_m.dart';
import 'hc_receta_medica_m.dart';
import 'med_evolucion_clinica_diag_cie_m.dart';
part 'hc_consulta_externa_m.g.dart';

@JsonSerializable()
class HcConsultaExternaM extends HcEvolClinicaTipo {
  @JsonKey(includeToJson: false, includeFromJson: false)
  static const motivoConsultaCodigo = "motivoConsulta";
  @JsonKey(includeToJson: false, includeFromJson: false)
  static const diagnosticoCodigo = "diagnostico";
  @JsonKey(includeToJson: false, includeFromJson: false)
  static const recomendacionesCodigo = "recomendaciones";
  @JsonKey(includeToJson: false, includeFromJson: false)
  static const examenFisicoCodigo = "examenFisico";
  @JsonKey(includeToJson: false, includeFromJson: false)
  static const tratamientoCodigo = "tratamiento";
  @JsonKey(includeToJson: false, includeFromJson: false)
  static const observacionesCodigo = "examenFisico";

  String? codigo = "0000";
  @JsonKey(includeToJson: false, includeFromJson: false)
  HcConsultaExternaDatosM datosEvolucion = HcConsultaExternaDatosM.empty();

  String pacienteId = GenTokens.GenericTokens;

  DateTime? fechaConsulta = DateTime.now();

  String? medicoId = GenTokens.GenericTokens;

  List<HcRecetaMedicaM>? recetasList =
      List<HcRecetaMedicaM>.empty(growable: true);
  List<CompraVentaServicioM>? laboratorioList =
      List<CompraVentaServicioM>.empty(growable: true);

  ClasificadorDetM? tipoRegistro = ClasificadorDetM.empty();

  String? cvCompraVentaDetId;
  late List<MedEvolucionClinicaDiagCieM> medEvolucionClinicaDignosticoCies =
      List.empty();

  @JsonKey(includeFromJson: false, includeToJson: false)
  late final List<HcConsultaExternaM> items;

  PersonaMedicoDatoM? personaMedico;

  String? creadorId = GenTokens.GenericTokens;
  String? creadorDesc = "";
  DateTime? creadorFecha = DateTime.now();
  String? modificadorId;
  String? modificadorDesc;
  DateTime? modificadorFecha;

  HcConsultaExternaM() {
    tipoRegistroId = EvolClinicaTipoConsultaTks.consulta_nueva;
    tipoRegistroDesc = "Consulta Nueva";
  }

  HcConsultaExternaM.empty();

  HcConsultaExternaM.fromMapJson(List<dynamic>? json) {
    items = json?.map((e) => HcConsultaExternaM.fromJson(e)).toList() ??
        List.empty();
  }

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory HcConsultaExternaM.fromJson(Map<String, dynamic> json) {
    HcConsultaExternaM instance = _$HcConsultaExternaMFromJson(json);
    instance.datosEvolucion =
        HcConsultaExternaDatosM.fromJson(jsonDecode(json["datosEvolucion"]));
    return instance;
  }

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() {
    var json = _$HcConsultaExternaMToJson(this);
    json['fechaConsulta'] = fechaConsulta?.toUtc().toIso8601String();
    json["datosEvolucion"] = datosEvolucion.toJson();
    return json;
  }
}
