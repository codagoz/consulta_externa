// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producto_serv_laboratorio_m.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductoServLaboratorioListM _$ProductoServLaboratorioListMFromJson(
        Map<String, dynamic> json) =>
    ProductoServLaboratorioListM()
      ..id = json['id'] as String?
      ..nombre = json['nombre'] as String
      ..codigo = json['codigo'] as String
      ..contadorUso = (json['contadorUso'] as num).toInt()
      ..esServicio = json['esServicio'] as bool
      ..padreId = json['padreId'] as String?
      ..padrePath = json['padrePath'] as List<dynamic>
      ..pesoOrden = (json['pesoOrden'] as num).toInt()
      ..precioBase = (json['precioBase'] as num).toDouble()
      ..texto1 = json['texto1'] as String
      ..unidadMedidaId = json['unidadMedidaId'] as String;

Map<String, dynamic> _$ProductoServLaboratorioListMToJson(
        ProductoServLaboratorioListM instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nombre': instance.nombre,
      'codigo': instance.codigo,
      'contadorUso': instance.contadorUso,
      'esServicio': instance.esServicio,
      'padreId': instance.padreId,
      'padrePath': instance.padrePath,
      'pesoOrden': instance.pesoOrden,
      'precioBase': instance.precioBase,
      'texto1': instance.texto1,
      'unidadMedidaId': instance.unidadMedidaId,
    };
