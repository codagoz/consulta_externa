// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_laboratorio_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcLaboratorioM _$HcLaboratorioMFromJson(Map<String, dynamic> json) =>
    HcLaboratorioM()
      ..id = json['id'] as String?
      ..tipoLaboratorio = json['tipoLaboratorio'] == null
          ? null
          : ClasificadorDetM.fromJson(
              json['tipoLaboratorio'] as Map<String, dynamic>)
      ..ordenRegistroPrestacionId =
          (json['ordenRegistroPrestacionId'] as num?)?.toInt()
      ..serviciosProveedorPrecioId =
          (json['serviciosProveedorPrecioId'] as num?)?.toInt()
      ..fechaOrdenMedico = json['fechaOrdenMedico'] == null
          ? null
          : DateTime.parse(json['fechaOrdenMedico'] as String)
      ..paciente = json['paciente'] == null
          ? null
          : PerPersonaPacienteNaturalM.fromJson(
              json['paciente'] as Map<String, dynamic>)
      ..pacienteId = json['pacienteId'] as String?
      ..observaciones = json['observaciones'] as String?
      ..recomendaciones = json['recomendaciones'] as String?
      ..diagnosticoPresuntivo = json['diagnosticoPresuntivo'] as String?
      ..medicoId = json['medicoId'] as String?
      ..personaMedico = json['personaMedico'] == null
          ? null
          : PersonaMedicoDatoM.fromJson(
              json['personaMedico'] as Map<String, dynamic>)
      ..estadoId = (json['estadoId'] as num?)?.toInt()
      ..estadoDesc = json['estadoDesc'] as String?
      ..laboratorioDet = (json['laboratorioDet'] as List<dynamic>?)
          ?.map((e) => HcLaboratorioDetM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..medicoExternoId = (json['medicoExternoId'] as num?)?.toInt()
      ..personaMedicoExt = json['personaMedicoExt'] == null
          ? null
          : PersonaMedicoDatoM.fromJson(
              json['personaMedicoExt'] as Map<String, dynamic>)
      ..laboratorioOrigenId = (json['laboratorioOrigenId'] as num?)?.toInt();

Map<String, dynamic> _$HcLaboratorioMToJson(HcLaboratorioM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoLaboratorio': instance.tipoLaboratorio,
      'ordenRegistroPrestacionId': instance.ordenRegistroPrestacionId,
      'serviciosProveedorPrecioId': instance.serviciosProveedorPrecioId,
      'fechaOrdenMedico': instance.fechaOrdenMedico?.toIso8601String(),
      'paciente': instance.paciente,
      'pacienteId': instance.pacienteId,
      'observaciones': instance.observaciones,
      'recomendaciones': instance.recomendaciones,
      'diagnosticoPresuntivo': instance.diagnosticoPresuntivo,
      'medicoId': instance.medicoId,
      'personaMedico': instance.personaMedico,
      'estadoId': instance.estadoId,
      'estadoDesc': instance.estadoDesc,
      'laboratorioDet': instance.laboratorioDet,
      'medicoExternoId': instance.medicoExternoId,
      'personaMedicoExt': instance.personaMedicoExt,
      'laboratorioOrigenId': instance.laboratorioOrigenId,
    };
