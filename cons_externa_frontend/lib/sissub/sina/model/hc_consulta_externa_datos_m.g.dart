// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hc_consulta_externa_datos_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HcConsultaExternaDatosM _$HcConsultaExternaDatosMFromJson(
        Map<String, dynamic> json) =>
    HcConsultaExternaDatosM()
      ..motivoConsulta = json['motivoConsulta'] as String
      ..examenFisico = json['examenFisico'] as String
      ..diagnosticoExt = json['diagnosticoExt'] as String
      ..tratamiento = json['tratamiento'] as String
      ..recomendaciones = json['recomendaciones'] as String
      ..observaciones = json['observaciones'] as String;

Map<String, dynamic> _$HcConsultaExternaDatosMToJson(
        HcConsultaExternaDatosM instance) =>
    <String, dynamic>{
      'motivoConsulta': instance.motivoConsulta,
      'examenFisico': instance.examenFisico,
      'diagnosticoExt': instance.diagnosticoExt,
      'tratamiento': instance.tratamiento,
      'recomendaciones': instance.recomendaciones,
      'observaciones': instance.observaciones,
    };
