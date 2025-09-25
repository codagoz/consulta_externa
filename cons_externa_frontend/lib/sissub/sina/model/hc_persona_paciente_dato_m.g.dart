// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_persona_paciente_dato_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerPersonaPacienteNaturalM _$PerPersonaPacienteNaturalMFromJson(
        Map<String, dynamic> json) =>
    PerPersonaPacienteNaturalM()
      ..id = json['id'] as String?
      ..tipoRegistroId = json['tipoRegistroId'] as String?
      ..tipoRegistroDesc = json['tipoRegistroDesc'] as String?
      ..nombre = json['nombre'] as String?
      ..apPaterno = json['apPaterno'] as String?
      ..apMaterno = json['apMaterno'] as String?
      ..entidadId = json['entidadId'] as String?
      ..entidad = json['entidad'] == null
          ? null
          : EntidadDatoM.fromJson(json['entidad'] as Map<String, dynamic>)
      ..lugarNacimientoId = json['lugarNacimientoId'] as String?
      ..docIdentidad = json['docIdentidad'] as String?
      ..docIdentidadComp = json['docIdentidadComp'] as String?
      ..docIdentidadExpId = json['docIdentidadExpId'] as String?
      ..sexoId = json['sexoId'] as String?
      ..fechaNac = json['fechaNac'] == null
          ? null
          : DateTime.parse(json['fechaNac'] as String)
      ..dirParticular = json['dirParticular'] as String?
      ..codigoHc = json['codigoHc'] as String?
      ..tipoSangreId = json['tipoSangreId'] as String?
      ..tipoSangreDesc = json['tipoSangreDesc'] as String?
      ..medCondicionMedica = (json['medCondicionMedica'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList();

Map<String, dynamic> _$PerPersonaPacienteNaturalMToJson(
        PerPersonaPacienteNaturalM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoRegistroId': instance.tipoRegistroId,
      'tipoRegistroDesc': instance.tipoRegistroDesc,
      'nombre': instance.nombre,
      'apPaterno': instance.apPaterno,
      'apMaterno': instance.apMaterno,
      'entidadId': instance.entidadId,
      'entidad': instance.entidad,
      'lugarNacimientoId': instance.lugarNacimientoId,
      'docIdentidad': instance.docIdentidad,
      'docIdentidadComp': instance.docIdentidadComp,
      'docIdentidadExpId': instance.docIdentidadExpId,
      'sexoId': instance.sexoId,
      'fechaNac': instance.fechaNac?.toIso8601String(),
      'dirParticular': instance.dirParticular,
      'codigoHc': instance.codigoHc,
      'tipoSangreId': instance.tipoSangreId,
      'tipoSangreDesc': instance.tipoSangreDesc,
      'medCondicionMedica': instance.medCondicionMedica,
    };
