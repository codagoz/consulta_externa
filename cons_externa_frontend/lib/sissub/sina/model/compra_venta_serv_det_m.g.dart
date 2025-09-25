// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compra_venta_serv_det_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompraVentaServDetM _$CompraVentaServDetMFromJson(Map<String, dynamic> json) =>
    CompraVentaServDetM(
      id: json['id'] as String?,
    )
      ..tipoEntSalDetId = (json['tipoEntSalDetId'] as num).toInt()
      ..tipoEntSalDetDesc = json['tipoEntSalDetDesc'] as String
      ..padreId =
          (json['padreId'] as List<dynamic>).map((e) => e as String).toList()
      ..productoServicioId = json['productoServicioId'] as String
      ..productoServicioDesc = json['productoServicioDesc'] as String
      ..productoServicioCodigo = json['productoServicioCodigo'] as String
      ..precio_compra_venta = (json['precio_compra_venta'] as num).toDouble()
      ..precio_venta = (json['precio_venta'] as num).toDouble()
      ..cantidad = (json['cantidad'] as num).toDouble()
      ..isItemSelected = json['isItemSelected'] as bool
      ..notaEntSalId = json['notaEntSalId'] as String
      ..notaEntSal = json['notaEntSal'] == null
          ? null
          : CompraVentaServicioM.fromJson(
              json['notaEntSal'] as Map<String, dynamic>)
      ..notaEntSalDesc = json['notaEntSalDesc'] as String;

Map<String, dynamic> _$CompraVentaServDetMToJson(
        CompraVentaServDetM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoEntSalDetId': instance.tipoEntSalDetId,
      'tipoEntSalDetDesc': instance.tipoEntSalDetDesc,
      'padreId': instance.padreId,
      'productoServicioId': instance.productoServicioId,
      'productoServicioDesc': instance.productoServicioDesc,
      'productoServicioCodigo': instance.productoServicioCodigo,
      'precio_compra_venta': instance.precio_compra_venta,
      'precio_venta': instance.precio_venta,
      'cantidad': instance.cantidad,
      'isItemSelected': instance.isItemSelected,
      'notaEntSalId': instance.notaEntSalId,
      'notaEntSal': instance.notaEntSal,
      'notaEntSalDesc': instance.notaEntSalDesc,
    };
