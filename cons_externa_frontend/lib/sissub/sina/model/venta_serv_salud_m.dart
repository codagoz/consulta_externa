import 'package:consulta_externa/sissub/sina/model/venta_serv_salud_det_m.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'venta_serv_salud_m.g.dart';

@JsonSerializable()
class VentaServSaludM extends BaseM {
  String? almacenId;
  String? codigo;
  String? observaciones;
  @JsonKey(includeToJson: false, includeFromJson: false)
  String? receptorDesc;
  String? receptorId;

  var detalleList = List<VentaServSaludDetM>.empty(growable: true);

  VentaServSaludM() {}

  static String toStaticString(VentaServSaludM prdSev) {
    return "${prdSev.codigo} .:. ${prdSev.receptorDesc}";
  }

  // CompraVentaServicioM.fromMapJson(List<dynamic>? json) {
  //   items = json?.map((e) => CompraVentaServicioM.fromJson(e)).toList() ??
  //       List.empty();
  // }

  /// Connect the generated [_$CompraVentaServicioM] function to the `fromJson`
  /// factory.
  factory VentaServSaludM.fromJson(Map<String, dynamic> json) =>
      _$VentaServSaludMFromJson(json);

  /// Connect the generated [_$VentaServSaludM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$VentaServSaludMToJson(this);
}
