import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';

import 'clasificador_det_m.dart';
import 'hc_receta_medica_det_m.dart';
import 'persona_medico_dato_m.dart';
part 'hc_receta_medica_m.g.dart';

@JsonSerializable()
class HcRecetaMedicaM extends BaseM {
  ClasificadorDetM? tipoReceta;
  int personaId = -1;

  String? personaDesc;

  DateTime? fechaReceta;

  PersonaMedicoDatoM? medico;

  PersonaMedicoDatoM? medicoExterno;

  String? observaciones;
  bool? farmaciaLiname;

  var isEditing;

  List<HcRecetaMedicaDetM> detalleList = [];

  HcRecetaMedicaM();

  HcRecetaMedicaM.empty();

  /// Connect the generated [_$HcRecetaMedicaM] function to the `fromJson`
  /// factory.
  factory HcRecetaMedicaM.fromJson(Map<String, dynamic> json) =>
      _$HcRecetaMedicaMFromJson(json);

  /// Connect the generated [_$HcRecetaMedicaM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcRecetaMedicaMToJson(this);
}
