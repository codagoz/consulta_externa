// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_evol_clinica_list_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcEvolClinicaListM _$HcEvolClinicaListMFromJson(Map<String, dynamic> json) =>
    HcEvolClinicaListM(
      id: json['id'] as String?,
      codigo: json['codigo'] as String?,
      fechaConsulta: json['fechaConsulta'] == null
          ? null
          : DateTime.parse(json['fechaConsulta'] as String),
      personaId: json['personaId'] as String?,
      padreId: json['padreId'] as String?,
      padrePath: (json['padrePath'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      cvCompraVentaDetId: json['cvCompraVentaDetId'] as String?,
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
      ..tipoRegistroDesc = json['tipoRegistroDesc'] as String?
      ..medEvolucionClinicaDignosticoCies =
          (json['medEvolucionClinicaDignosticoCies'] as List<dynamic>)
              .map((e) => MedEvolucionClinicaDiagCieM.fromJson(
                  e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$HcEvolClinicaListMToJson(HcEvolClinicaListM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipoRegistroId': instance.tipoRegistroId,
      'tipoRegistroDesc': instance.tipoRegistroDesc,
      'codigo': instance.codigo,
      'fechaConsulta': instance.fechaConsulta?.toIso8601String(),
      'personaId': instance.personaId,
      'padreId': instance.padreId,
      'padrePath': instance.padrePath,
      'cvCompraVentaDetId': instance.cvCompraVentaDetId,
      'medEvolucionClinicaDignosticoCies':
          instance.medEvolucionClinicaDignosticoCies,
      'creadorId': instance.creadorId,
      'creadorDesc': instance.creadorDesc,
      'creadorFecha': instance.creadorFecha.toIso8601String(),
      'modificadorId': instance.modificadorId,
      'modificadorDesc': instance.modificadorDesc,
      'modificadorFecha': instance.modificadorFecha?.toIso8601String(),
    };
