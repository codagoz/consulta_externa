import 'package:consulta_externa/sissub/sina/model/compra_venta_serv_det_m.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'compra_venta_servicio_m.g.dart';

@JsonSerializable()
class CompraVentaServicioM extends BaseM {
  int tipoEntSal = -1;

  String tipoEntSalDesc = "";

  String personaId = "";

  String codigo = "";

  DateTime? fechaDoc;

  String proveedorId = "-1";

  String proveedorDesc = "";

  String receptorId = "-1";

  String receptorDesc = "";

  String almacenId = "-1";

  String almacenDesc = "";

  String? observaciones;

  String estadoId = "-1";

  String estadoDesc = "";

  String origenTipoId = "-1";

  String origenTipoDesc = "";

  List<String> etiquetas = [];

  bool isEditing = false;

  var detalleList = List<CompraVentaServDetM>.empty(growable: true);

  CompraVentaServicioM();

  static String toStaticString(CompraVentaServicioM prdSev) {
    return "${prdSev.codigo} .:. ${prdSev.receptorDesc}";
  }

  // CompraVentaServicioM.fromMapJson(List<dynamic>? json) {
  //   items = json?.map((e) => CompraVentaServicioM.fromJson(e)).toList() ??
  //       List.empty();
  // }

  /// Connect the generated [_$CompraVentaServicioM] function to the `fromJson`
  /// factory.
  factory CompraVentaServicioM.fromJson(Map<String, dynamic> json) =>
      _$CompraVentaServicioMFromJson(json);

  /// Connect the generated [_$CompraVentaServicioM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$CompraVentaServicioMToJson(this);
}
