// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'med_evolucion_clinica_diag_cie_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedEvolucionClinicaDiagCieM _$MedEvolucionClinicaDiagCieMFromJson(
        Map<String, dynamic> json) =>
    MedEvolucionClinicaDiagCieM(
      activo: json['activo'] as bool?,
      medDiagnosticoCieDesc: json['medDiagnosticoCieDesc'] as String?,
      medDiagnosticoCieId: json['medDiagnosticoCieId'] as String?,
      medEvolucionClinicaId: json['medEvolucionClinicaId'] as String?,
      creadorId: json['creadorId'] as String?,
      creadorDesc: json['creadorDesc'] as String?,
      creadorFecha: json['creadorFecha'] == null
          ? null
          : DateTime.parse(json['creadorFecha'] as String),
      modificadorId: json['modificadorId'] as String?,
      modificadorDesc: json['modificadorDesc'] as String?,
      modificadorFecha: json['modificadorFecha'] == null
          ? null
          : DateTime.parse(json['modificadorFecha'] as String),
    )..id = json['id'] as String?;

Map<String, dynamic> _$MedEvolucionClinicaDiagCieMToJson(
        MedEvolucionClinicaDiagCieM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'medDiagnosticoCieDesc': instance.medDiagnosticoCieDesc,
      'medDiagnosticoCieId': instance.medDiagnosticoCieId,
      'medEvolucionClinicaId': instance.medEvolucionClinicaId,
      'activo': instance.activo,
      'creadorDesc': instance.creadorDesc,
      'creadorFecha': instance.creadorFecha?.toIso8601String(),
      'creadorId': instance.creadorId,
      'modificadorDesc': instance.modificadorDesc,
      'modificadorFecha': instance.modificadorFecha?.toIso8601String(),
      'modificadorId': instance.modificadorId,
    };
