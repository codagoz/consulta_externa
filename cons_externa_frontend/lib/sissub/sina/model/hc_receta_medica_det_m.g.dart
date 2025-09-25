// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_receta_medica_det_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcRecetaMedicaDetM _$HcRecetaMedicaDetMFromJson(Map<String, dynamic> json) =>
    HcRecetaMedicaDetM()
      ..id = json['id'] as String?
      ..productoId = json['productoId'] as String?
      ..productoCodigo = json['productoCodigo'] as String?
      ..medicamentoDesc = json['medicamentoDesc'] as String?
      ..productoTipoDesc = json['productoTipoDesc'] as String?
      ..cantidad = (json['cantidad'] as num?)?.toDouble()
      ..indicaciones = json['indicaciones'] as String?
      ..isManual = json['isManual'] as bool?
      ..cantidadExistente = (json['cantidadExistente'] as num?)?.toDouble()
      ..producto = json['producto'] == null
          ? null
          : ProductoServicioListM.fromJson(
              json['producto'] as Map<String, dynamic>);

Map<String, dynamic> _$HcRecetaMedicaDetMToJson(HcRecetaMedicaDetM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productoId': instance.productoId,
      'productoCodigo': instance.productoCodigo,
      'medicamentoDesc': instance.medicamentoDesc,
      'productoTipoDesc': instance.productoTipoDesc,
      'cantidad': instance.cantidad,
      'indicaciones': instance.indicaciones,
      'isManual': instance.isManual,
      'cantidadExistente': instance.cantidadExistente,
      'producto': instance.producto,
    };
