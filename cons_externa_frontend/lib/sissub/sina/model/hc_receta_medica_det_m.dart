import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';

import 'producto_servicio_m.dart';
part 'hc_receta_medica_det_m.g.dart';

@JsonSerializable()
class HcRecetaMedicaDetM extends BaseM {
  String? productoId;

  String? productoCodigo;

  String? medicamentoDesc;

  String? productoTipoDesc;

  double? cantidad;

  String? indicaciones;

  bool? isManual;

  double? cantidadExistente;

  ProductoServicioListM? producto;

  HcRecetaMedicaDetM();

  HcRecetaMedicaDetM.empty();

  /// Connect the generated [_$HcRecetaMedicaDetM] function to the `fromJson`
  /// factory.
  factory HcRecetaMedicaDetM.fromJson(Map<String, dynamic> json) =>
      _$HcRecetaMedicaDetMFromJson(json);

  /// Connect the generated [_$HcRecetaMedicaDetM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcRecetaMedicaDetMToJson(this);

  static toStaticString(HcRecetaMedicaDetM recetaDet) {
    return "${recetaDet.productoCodigo} .:. ${recetaDet.medicamentoDesc}";
  }
}
