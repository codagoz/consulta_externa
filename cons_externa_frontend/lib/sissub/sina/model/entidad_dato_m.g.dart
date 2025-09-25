// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entidad_dato_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EntidadDatoM _$EntidadDatoMFromJson(Map<String, dynamic> json) => EntidadDatoM()
  ..id = json['id'] as String?
  ..personaNaturalId = json['personaNaturalId'] as String?
  ..nombre = json['nombre'] as String?
  ..descripcion = json['descripcion'] as String?;

Map<String, dynamic> _$EntidadDatoMToJson(EntidadDatoM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'personaNaturalId': instance.personaNaturalId,
      'nombre': instance.nombre,
      'descripcion': instance.descripcion,
    };
