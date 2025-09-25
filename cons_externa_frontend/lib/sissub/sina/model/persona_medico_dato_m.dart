import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';

part 'persona_medico_dato_m.g.dart';

@JsonSerializable()
class PersonaMedicoDatoM extends BaseM {
  String? descripcion;

  PersonaMedicoDatoM();

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory PersonaMedicoDatoM.fromJson(Map<String, dynamic> json) =>
      _$PersonaMedicoDatoMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$PersonaMedicoDatoMToJson(this);

  static toStaticString(PersonaMedicoDatoM option) {
    return option.descripcion ?? "";
  }
}
