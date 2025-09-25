import 'package:consulta_externa/sissub/sina/model/producto_servicio_m.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';

part 'hc_laboratorio_det_m.g.dart';

@JsonSerializable()
class HcLaboratorioDetM extends BaseM {
  double? precio;
  ProductoServicioListM? producto;

  String? productoServicioId;

  String? productoServicioDesc;

  String? medEvolucionClinicaId;

  var productoId;

  String? productoTipoDesc;

  String? medicamentoDesc;

  String? productoCodigo;

  double cantidad = 0;

  HcLaboratorioDetM();
  HcLaboratorioDetM.empty();

  /// Connect the generated [_$HcLaboratorioDetM] function to the `fromJson`
  /// factory.
  factory HcLaboratorioDetM.fromJson(Map<String, dynamic> json) =>
      _$HcLaboratorioDetMFromJson(json);

  /// Connect the generated [_$HcLaboratorioDetM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcLaboratorioDetMToJson(this);
}
