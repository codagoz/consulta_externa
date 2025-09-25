// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'med_diagnostico_cie_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedDiagnosticoCieM _$MedDiagnosticoCieMFromJson(Map<String, dynamic> json) =>
    MedDiagnosticoCieM(
      codigo: json['codigo'] as String?,
      descripcion: json['descripcion'] as String?,
      padreId: json['padreId'] as String?,
      path: (json['path'] as List<dynamic>?)?.map((e) => e as String).toList(),
      versionId: json['versionId'] as String?,
      versionDesc: json['versionDesc'] as String?,
    )..id = json['id'] as String?;

Map<String, dynamic> _$MedDiagnosticoCieMToJson(MedDiagnosticoCieM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'codigo': instance.codigo,
      'descripcion': instance.descripcion,
      'padreId': instance.padreId,
      'path': instance.path,
      'versionId': instance.versionId,
      'versionDesc': instance.versionDesc,
    };
