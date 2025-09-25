// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compra_venta_servicio_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompraVentaServicioM _$CompraVentaServicioMFromJson(
        Map<String, dynamic> json) =>
    CompraVentaServicioM()
      ..id = json['id'] as String?
      ..tipoEntSal = (json['tipoEntSal'] as num).toInt()
      ..tipoEntSalDesc = json['tipoEntSalDesc'] as String
      ..personaId = json['personaId'] as String
      ..codigo = json['codigo'] as String
      ..fechaDoc = json['fechaDoc'] == null
          ? null
          : DateTime.parse(json['fechaDoc'] as String)
      ..proveedorId = json['proveedorId'] as String
      ..proveedorDesc = json['proveedorDesc'] as String
      ..receptorId = json['receptorId'] as String
      ..receptorDesc = json['receptorDesc'] as String
      ..almacenId = json['almacenId'] as String
      ..almacenDesc = json['almacenDesc'] as String
      ..observaciones = json['observaciones'] as String?
      ..estadoId = json['estadoId'] as String
      ..estadoDesc = json['estadoDesc'] as String
      ..origenTipoId = json['origenTipoId'] as String
      ..origenTipoDesc = json['origenTipoDesc'] as String
      ..etiquetas =
          (json['etiquetas'] as List<dynamic>).map((e) => e as String).toList()
      ..isEditing = json['isEditing'] as bool
      ..detalleList = (json['detalleList'] as List<dynamic>)
          .map((e) => CompraVentaServDetM.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$CompraVentaServicioMToJson(
        CompraVentaServicioM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoEntSal': instance.tipoEntSal,
      'tipoEntSalDesc': instance.tipoEntSalDesc,
      'personaId': instance.personaId,
      'codigo': instance.codigo,
      'fechaDoc': instance.fechaDoc?.toIso8601String(),
      'proveedorId': instance.proveedorId,
      'proveedorDesc': instance.proveedorDesc,
      'receptorId': instance.receptorId,
      'receptorDesc': instance.receptorDesc,
      'almacenId': instance.almacenId,
      'almacenDesc': instance.almacenDesc,
      'observaciones': instance.observaciones,
      'estadoId': instance.estadoId,
      'estadoDesc': instance.estadoDesc,
      'origenTipoId': instance.origenTipoId,
      'origenTipoDesc': instance.origenTipoDesc,
      'etiquetas': instance.etiquetas,
      'isEditing': instance.isEditing,
      'detalleList': instance.detalleList,
    };
