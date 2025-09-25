import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'clasificador_det_m.g.dart';

@JsonSerializable()
class ClasificadorDetM extends BaseM {
  String? nombre = "";
  String? codigo = "";
  String? descripcion = "";
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool? seleccionado = false;
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool? selecAlergias = false;
  @JsonKey(includeFromJson: false, includeToJson: false)
  late final List<ClasificadorDetM> items;
  ClasificadorDetM(
      {super.id,
      this.nombre,
      this.codigo,
      this.descripcion,
      this.seleccionado,
      this.selecAlergias});

  ClasificadorDetM.empty();

  ClasificadorDetM.fromMapJson(List<dynamic>? json) {
    items =
        json?.map((e) => ClasificadorDetM.fromJson(e)).toList() ?? List.empty();
  }

  /// Connect the generated [_$ClasificadorDetM] function to the `fromJson`
  /// factory.
  factory ClasificadorDetM.fromJson(Map<String, dynamic> json) =>
      _$ClasificadorDetMFromJson(json);

  /// Connect the generated [_$ClasificadorDetM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ClasificadorDetMToJson(this);

  static toStaticString(ClasificadorDetM option) {
    return "${option.codigo} ${option.nombre}";
  }
}
