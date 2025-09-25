// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venta_serv_salud_det_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VentaServSaludDetM _$VentaServSaludDetMFromJson(Map<String, dynamic> json) =>
    VentaServSaludDetM(
      id: json['id'] as String?,
    )
      ..productoServicioId = json['productoServicioId'] as String
      ..productoServicioDesc = json['productoServicioDesc'] as String
      ..productoServicioCodigo = json['productoServicioCodigo'] as String
      ..precioCompraVenta = (json['precioCompraVenta'] as num).toDouble()
      ..precioVenta = (json['precioVenta'] as num).toDouble()
      ..cantidad = (json['cantidad'] as num).toDouble()
      ..notaEntSalId = json['notaEntSalId'] as String
      ..observaciones = json['observaciones'] as String;

Map<String, dynamic> _$VentaServSaludDetMToJson(VentaServSaludDetM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productoServicioId': instance.productoServicioId,
      'productoServicioDesc': instance.productoServicioDesc,
      'productoServicioCodigo': instance.productoServicioCodigo,
      'precioCompraVenta': instance.precioCompraVenta,
      'precioVenta': instance.precioVenta,
      'cantidad': instance.cantidad,
      'notaEntSalId': instance.notaEntSalId,
      'observaciones': instance.observaciones,
    };
