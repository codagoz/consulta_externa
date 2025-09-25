// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_consulta_externa_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcConsultaExternaM _$HcConsultaExternaMFromJson(Map<String, dynamic> json) =>
    HcConsultaExternaM()
      ..id = json['id'] as String?
      ..tipoRegistroId = json['tipoRegistroId'] as String?
      ..tipoRegistroDesc = json['tipoRegistroDesc'] as String?
      ..codigo = json['codigo'] as String?
      ..pacienteId = json['pacienteId'] as String
      ..fechaConsulta = json['fechaConsulta'] == null
          ? null
          : DateTime.parse(json['fechaConsulta'] as String)
      ..medicoId = json['medicoId'] as String?
      ..recetasList = (json['recetasList'] as List<dynamic>?)
          ?.map((e) => HcRecetaMedicaM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..laboratorioList = (json['laboratorioList'] as List<dynamic>?)
          ?.map((e) => CompraVentaServicioM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..tipoRegistro = json['tipoRegistro'] == null
          ? null
          : ClasificadorDetM.fromJson(
              json['tipoRegistro'] as Map<String, dynamic>)
      ..cvCompraVentaDetId = json['cvCompraVentaDetId'] as String?
      ..medEvolucionClinicaDignosticoCies =
          (json['medEvolucionClinicaDignosticoCies'] as List<dynamic>)
              .map((e) => MedEvolucionClinicaDiagCieM.fromJson(
                  e as Map<String, dynamic>))
              .toList()
      ..personaMedico = json['personaMedico'] == null
          ? null
          : PersonaMedicoDatoM.fromJson(
              json['personaMedico'] as Map<String, dynamic>)
      ..creadorId = json['creadorId'] as String?
      ..creadorDesc = json['creadorDesc'] as String?
      ..creadorFecha = json['creadorFecha'] == null
          ? null
          : DateTime.parse(json['creadorFecha'] as String)
      ..modificadorId = json['modificadorId'] as String?
      ..modificadorDesc = json['modificadorDesc'] as String?
      ..modificadorFecha = json['modificadorFecha'] == null
          ? null
          : DateTime.parse(json['modificadorFecha'] as String);

Map<String, dynamic> _$HcConsultaExternaMToJson(HcConsultaExternaM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoRegistroId': instance.tipoRegistroId,
      'tipoRegistroDesc': instance.tipoRegistroDesc,
      'codigo': instance.codigo,
      'pacienteId': instance.pacienteId,
      'fechaConsulta': instance.fechaConsulta?.toIso8601String(),
      'medicoId': instance.medicoId,
      'recetasList': instance.recetasList,
      'laboratorioList': instance.laboratorioList,
      'tipoRegistro': instance.tipoRegistro,
      'cvCompraVentaDetId': instance.cvCompraVentaDetId,
      'medEvolucionClinicaDignosticoCies':
          instance.medEvolucionClinicaDignosticoCies,
      'personaMedico': instance.personaMedico,
      'creadorId': instance.creadorId,
      'creadorDesc': instance.creadorDesc,
      'creadorFecha': instance.creadorFecha?.toIso8601String(),
      'modificadorId': instance.modificadorId,
      'modificadorDesc': instance.modificadorDesc,
      'modificadorFecha': instance.modificadorFecha?.toIso8601String(),
    };
