// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_laboratorio_det_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcLaboratorioDetM _$HcLaboratorioDetMFromJson(Map<String, dynamic> json) =>
    HcLaboratorioDetM()
      ..id = json['id'] as String?
      ..precio = (json['precio'] as num?)?.toDouble()
      ..producto = json['producto'] == null
          ? null
          : ProductoServicioListM.fromJson(
              json['producto'] as Map<String, dynamic>)
      ..productoServicioId = json['productoServicioId'] as String?
      ..productoServicioDesc = json['productoServicioDesc'] as String?
      ..medEvolucionClinicaId = json['medEvolucionClinicaId'] as String?
      ..productoId = json['productoId']
      ..productoTipoDesc = json['productoTipoDesc'] as String?
      ..medicamentoDesc = json['medicamentoDesc'] as String?
      ..productoCodigo = json['productoCodigo'] as String?
      ..cantidad = (json['cantidad'] as num).toDouble();

Map<String, dynamic> _$HcLaboratorioDetMToJson(HcLaboratorioDetM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'precio': instance.precio,
      'producto': instance.producto,
      'productoServicioId': instance.productoServicioId,
      'productoServicioDesc': instance.productoServicioDesc,
      'medEvolucionClinicaId': instance.medEvolucionClinicaId,
      'productoId': instance.productoId,
      'productoTipoDesc': instance.productoTipoDesc,
      'medicamentoDesc': instance.medicamentoDesc,
      'productoCodigo': instance.productoCodigo,
      'cantidad': instance.cantidad,
    };
