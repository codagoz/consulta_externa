// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_evol_clinica_save_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcEvolClinicaSaveM _$HcEvolClinicaSaveMFromJson(Map<String, dynamic> json) =>
    HcEvolClinicaSaveM(
      id: json['id'] as String?,
      codigo: json['codigo'] as String?,
      personaId: json['personaId'] as String?,
      padreId: json['padreId'] as String?,
      padrePath: (json['padrePath'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      creadorId: json['creadorId'] as String?,
      creadorDesc: json['creadorDesc'] as String?,
      creadorFecha: DateTime.parse(json['creadorFecha'] as String),
      modificadorId: json['modificadorId'] as String?,
      modificadorDesc: json['modificadorDesc'] as String?,
      modificadorFecha: json['modificadorFecha'] == null
          ? null
          : DateTime.parse(json['modificadorFecha'] as String),
    )
      ..tipoRegistroId = json['tipoRegistroId'] as String?
      ..tipoRegistroDesc = json['tipoRegistroDesc'] as String?;

Map<String, dynamic> _$HcEvolClinicaSaveMToJson(HcEvolClinicaSaveM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoRegistroId': instance.tipoRegistroId,
      'tipoRegistroDesc': instance.tipoRegistroDesc,
      'codigo': instance.codigo,
      'personaId': instance.personaId,
      'padreId': instance.padreId,
      'padrePath': instance.padrePath,
      'creadorId': instance.creadorId,
      'creadorDesc': instance.creadorDesc,
      'creadorFecha': instance.creadorFecha.toIso8601String(),
      'modificadorId': instance.modificadorId,
      'modificadorDesc': instance.modificadorDesc,
      'modificadorFecha': instance.modificadorFecha?.toIso8601String(),
    };
