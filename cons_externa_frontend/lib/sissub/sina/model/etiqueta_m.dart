import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'etiqueta_m.g.dart';

@JsonSerializable()
class EtiquetaM extends BaseM {
  String? nombre = "";
  String? descripcion = "";
  @JsonKey(includeFromJson: false, includeToJson: false)
  late final List<EtiquetaM> items;

  EtiquetaM({super.id, this.nombre, this.descripcion});

  EtiquetaM.empty();

  EtiquetaM.fromMapJson(List<dynamic>? json) {
    items = json?.map((e) => EtiquetaM.fromJson(e)).toList() ?? List.empty();
  }

  /// Connect the generated [_$ClasificadorDetM] function to the `fromJson`
  /// factory.
  factory EtiquetaM.fromJson(Map<String, dynamic> json) =>
      _$EtiquetaMFromJson(json);

  /// Connect the generated [_$ClasificadorDetM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$EtiquetaMToJson(this);

  static toStaticString(EtiquetaM option) {
    return "${option.nombre}";
  }
}
