// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_receta_medica_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcRecetaMedicaM _$HcRecetaMedicaMFromJson(Map<String, dynamic> json) =>
    HcRecetaMedicaM()
      ..id = json['id'] as String?
      ..tipoReceta = json['tipoReceta'] == null
          ? null
          : ClasificadorDetM.fromJson(
              json['tipoReceta'] as Map<String, dynamic>)
      ..personaId = (json['personaId'] as num).toInt()
      ..personaDesc = json['personaDesc'] as String?
      ..fechaReceta = json['fechaReceta'] == null
          ? null
          : DateTime.parse(json['fechaReceta'] as String)
      ..medico = json['medico'] == null
          ? null
          : PersonaMedicoDatoM.fromJson(json['medico'] as Map<String, dynamic>)
      ..medicoExterno = json['medicoExterno'] == null
          ? null
          : PersonaMedicoDatoM.fromJson(
              json['medicoExterno'] as Map<String, dynamic>)
      ..observaciones = json['observaciones'] as String?
      ..farmaciaLiname = json['farmaciaLiname'] as bool?
      ..isEditing = json['isEditing']
      ..detalleList = (json['detalleList'] as List<dynamic>)
          .map((e) => HcRecetaMedicaDetM.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$HcRecetaMedicaMToJson(HcRecetaMedicaM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoReceta': instance.tipoReceta,
      'personaId': instance.personaId,
      'personaDesc': instance.personaDesc,
      'fechaReceta': instance.fechaReceta?.toIso8601String(),
      'medico': instance.medico,
      'medicoExterno': instance.medicoExterno,
      'observaciones': instance.observaciones,
      'farmaciaLiname': instance.farmaciaLiname,
      'isEditing': instance.isEditing,
      'detalleList': instance.detalleList,
    };
