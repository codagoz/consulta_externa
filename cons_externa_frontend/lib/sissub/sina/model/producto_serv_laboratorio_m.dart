import 'package:sissub_commons/sissub/common/dto/base_m.dart';
import 'package:json_annotation/json_annotation.dart';
part 'producto_serv_laboratorio_m.g.dart';

@JsonSerializable()
class ProductoServLaboratorioListM extends BaseM {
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
  ProductoServLaboratorioListM();

  /// Connect the generated [_$ProductoServLaboratorioListM] function to the `fromJson`
  /// factory.
  factory ProductoServLaboratorioListM.fromJson(Map<String, dynamic> json) =>
      _$ProductoServLaboratorioListMFromJson(json);

  /// Connect the generated [_$ProductoServLaboratorioListM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ProductoServLaboratorioListMToJson(this);

  static toStaticString(ProductoServLaboratorioListM option) {
    return "${option.codigo} .:. ${option.nombre}";
  }

  ProductoServLaboratorioListM.empty();
}
