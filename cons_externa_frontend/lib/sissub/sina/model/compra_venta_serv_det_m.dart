import 'package:consulta_externa/sissub/sina/model/compra_venta_servicio_m.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'compra_venta_serv_det_m.g.dart';

@JsonSerializable()
class CompraVentaServDetM extends BaseM {
  int tipoEntSalDetId = -1;
  String tipoEntSalDetDesc = "";
  var padreId = ["manggo", "lemon", "watermelon", "guava"];
  String productoServicioId = "";
  String productoServicioDesc = "";
  String productoServicioCodigo = "";
  double precio_compra_venta = 0;
  double precio_venta = 0;
  double cantidad = 0;
  bool isItemSelected = false;
  String notaEntSalId = "";
  CompraVentaServicioM? notaEntSal = null;
  String notaEntSalDesc = "";

  CompraVentaServDetM({super.id});

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory CompraVentaServDetM.fromJson(Map<String, dynamic> json) =>
      _$CompraVentaServDetMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$CompraVentaServDetMToJson(this);
}
