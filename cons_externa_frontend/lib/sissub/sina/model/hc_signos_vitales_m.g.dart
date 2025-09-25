// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_signos_vitales_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcSignosVitalesM _$HcSignosVitalesMFromJson(Map<String, dynamic> json) =>
    HcSignosVitalesM()
      ..id = json['id'] as String?
      ..fecha =
          json['fecha'] == null ? null : DateTime.parse(json['fecha'] as String)
      ..peso = (json['peso'] as num?)?.toDouble()
      ..frecuenciaCardiaca = (json['frecuenciaCardiaca'] as num?)?.toDouble()
      ..fecuenciaRespiratoria = json['fecuenciaRespiratoria'] as String?
      ..edad = json['edad'] as String?
      ..talla = (json['talla'] as num?)?.toDouble()
      ..temperatura = json['temperatura'] as bool?
      ..presionArterialSistolica =
          (json['presionArterialSistolica'] as num?)?.toDouble()
      ..presionArterialDiastolica =
          (json['presionArterialDiastolica'] as num?)?.toDouble();

Map<String, dynamic> _$HcSignosVitalesMToJson(HcSignosVitalesM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fecha': instance.fecha?.toIso8601String(),
      'peso': instance.peso,
      'frecuenciaCardiaca': instance.frecuenciaCardiaca,
      'fecuenciaRespiratoria': instance.fecuenciaRespiratoria,
      'edad': instance.edad,
      'talla': instance.talla,
      'temperatura': instance.temperatura,
      'presionArterialSistolica': instance.presionArterialSistolica,
      'presionArterialDiastolica': instance.presionArterialDiastolica,
    };
