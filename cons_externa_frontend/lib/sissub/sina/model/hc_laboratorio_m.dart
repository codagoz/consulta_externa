import 'package:consulta_externa/sissub/sina/model/clasificador_det_m.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
import 'package:sissub_commons/sissub/common/tokens/gen_tokens.dart';
import 'hc_laboratorio_det_m.dart';
import 'persona_medico_dato_m.dart';
import 'hc_persona_paciente_dato_m.dart';

part 'hc_laboratorio_m.g.dart';

@JsonSerializable()
class HcLaboratorioM extends BaseM {
  @JsonKey(includeToJson: false, includeFromJson: false)
  get isEditing {
    return id == null || id == GenTokens.GenericTokens;
  }

  ClasificadorDetM? tipoLaboratorio;

  int? ordenRegistroPrestacionId;

  int? serviciosProveedorPrecioId;

  DateTime? fechaOrdenMedico;

  PerPersonaPacienteNaturalM? paciente;

  String? pacienteId;

  String? observaciones;

  String? recomendaciones;

  String? diagnosticoPresuntivo;

  String? medicoId;

  PersonaMedicoDatoM? personaMedico;

  int? estadoId;

  String? estadoDesc;

  List<HcLaboratorioDetM>? laboratorioDet;

  int? medicoExternoId = 0;

  PersonaMedicoDatoM? personaMedicoExt;

  int? laboratorioOrigenId;

  HcLaboratorioM() {}
  HcLaboratorioM.empty();

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory HcLaboratorioM.fromJson(Map<String, dynamic> json) =>
      _$HcLaboratorioMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcLaboratorioMToJson(this);
}
