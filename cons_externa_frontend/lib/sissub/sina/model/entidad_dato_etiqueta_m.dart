import 'package:json_annotation/json_annotation.dart';
part 'entidad_dato_etiqueta_m.g.dart';

@JsonSerializable()
class EntidadDatoEtiquetaM {
  String? id;
  String? etiquetaId;
  String? etiquetaDesc;
  EntidadDatoEtiquetaM();
  factory EntidadDatoEtiquetaM.fromJson(Map<String, dynamic> json) =>
      _$EntidadDatoEtiquetaMFromJson(json);
  Map<String, dynamic> toJson() => _$EntidadDatoEtiquetaMToJson(this);
}
