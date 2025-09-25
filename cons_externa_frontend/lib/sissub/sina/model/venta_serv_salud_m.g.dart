// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venta_serv_salud_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VentaServSaludM _$VentaServSaludMFromJson(Map<String, dynamic> json) =>
    VentaServSaludM()
      ..id = json['id'] as String?
      ..almacenId = json['almacenId'] as String?
      ..codigo = json['codigo'] as String?
      ..observaciones = json['observaciones'] as String?
      ..receptorId = json['receptorId'] as String?
      ..detalleList = (json['detalleList'] as List<dynamic>)
          .map((e) => VentaServSaludDetM.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$VentaServSaludMToJson(VentaServSaludM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'almacenId': instance.almacenId,
      'codigo': instance.codigo,
      'observaciones': instance.observaciones,
      'receptorId': instance.receptorId,
      'detalleList': instance.detalleList,
    };
