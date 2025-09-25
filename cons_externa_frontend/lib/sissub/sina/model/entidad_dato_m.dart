import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'entidad_dato_m.g.dart';

@JsonSerializable()
class EntidadDatoM extends BaseM {
  String? personaNaturalId = "";
  String? nombre = "";
  String? descripcion = "";

  EntidadDatoM();

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory EntidadDatoM.fromJson(Map<String, dynamic> json) =>
      _$EntidadDatoMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$EntidadDatoMToJson(this);
}
