import 'package:sissub_commons/sissub/common/dto/base_m.dart';
import 'package:json_annotation/json_annotation.dart';
part 'producto_servicio_m.g.dart';

@JsonSerializable()
class ProductoServicioListM extends BaseM {
  /// <summary>
  /// Nombre del producto
  /// </summary>
  String nombre = "";

  /// <summary>
  /// Codigo del producto
  /// </summary>
  String codigo = "";

  /// <summary>
  /// Si esta activo
  /// </summary>
  ///
  @JsonKey(includeFromJson: false)
  bool activo = false;
  int contadorUso = -1;
  bool esServicio = false;
  String? padreId = "-1";
  List padrePath = List.empty();
  int pesoOrden = -1;
  double precioBase = 0.0;
  String texto1 = "";
  String unidadMedidaId = "-1";

  @JsonKey(includeFromJson: false, includeToJson: false)
  late final List<ProductoServicioListM> items;

  ProductoServicioListM({this.codigo = "", this.nombre = ""});

  ProductoServicioListM.empty();
  String toString() {
    return "$codigo.:.$nombre";
  }

  static String toStaticString(ProductoServicioListM prdSev) {
    return "${prdSev.codigo} .:. ${prdSev.nombre}";
  }

  ProductoServicioListM.fromMapJson(List<dynamic>? json) {
    items = json?.map((e) => ProductoServicioListM.fromJson(e)).toList() ??
        List.empty();
  }

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory ProductoServicioListM.fromJson(Map<String, dynamic> json) =>
      _$ProductoServicioListMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ProductoServicioListMToJson(this);
}
