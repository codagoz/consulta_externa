import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'venta_serv_salud_det_m.g.dart';

@JsonSerializable()
class VentaServSaludDetM extends BaseM {
  String productoServicioId = "";
  String productoServicioDesc = "";
  String productoServicioCodigo = "";
  double precioCompraVenta = 0;
  double precioVenta = 0;
  double cantidad = 0;
  @JsonKey(includeToJson: false, includeFromJson: false)
  bool isItemSelected = false;
  String notaEntSalId = "";
  String observaciones = "";

  VentaServSaludDetM({super.id});

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory VentaServSaludDetM.fromJson(Map<String, dynamic> json) =>
      _$VentaServSaludDetMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$VentaServSaludDetMToJson(this);
}
