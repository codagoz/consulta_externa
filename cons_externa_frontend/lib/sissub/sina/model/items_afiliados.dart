import 'package:consulta_externa/sissub/sina/model/persona.dart';
import 'package:sissub_commons/sissub/common/utils/date_format_converter.dart';

class ItemsAfiliados {
  ItemsAfiliados(
      {required this.id,
      required this.codigoMatricula,
      required this.persona,
      required this.fechaAfiliacion});
  late final String id;
  late final String codigoMatricula;
  late final Persona persona;
  late final DateTime fechaAfiliacion;
  bool esVigente = false;
  DateTime? fechaFinVigencia;
  DateTime? fechaFinAtencion;
  DateTime? fechaFinAtencionCesantia;
  bool isItemSelected = false;
  String fechaLiteral = "";

  ItemsAfiliados.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    codigoMatricula = json['codigoMatricula'];
    fechaAfiliacion = DateFormaConverter.parseStringToDateyyyyMMddTHHmmssZ(
        json['fechaAfiliacion']);
    fechaFinVigencia = json['fechaFinVigencia'] == null
        ? json['fechaFinVigencia']
        : DateFormaConverter.parseStringToDateyyyyMMddTHHmmssZ(
            json['fechaFinVigencia']);
    fechaFinAtencion = json['fechaFinAtencion'] == null
        ? json['fechaFinAtencion']
        : DateFormaConverter.parseStringToDateyyyyMMddTHHmmssZ(
            json['fechaFinAtencion']);
    fechaFinAtencionCesantia = json['fechaFinAtencionCesantia'] == null
        ? json['fechaFinAtencionCesantia']
        : DateFormaConverter.parseStringToDateyyyyMMddTHHmmssZ(
            json['fechaFinAtencionCesantia']);
    persona = Persona.fromJson(json['persona']);

    if (json['fechaFinAtencionCesantia'] != null) {
      DateTime fechaActual = DateTime.now();
      DateTime fechaFinCesantia =
          DateFormaConverter.parseStringToDateyyyyMMddTHHmmssZ(
              json['fechaFinAtencionCesantia']);
      int resultado = fechaFinCesantia.compareTo(fechaActual);
      if (resultado == 0 || resultado > 0) {
        esVigente = true;
        try {
          fechaLiteral = DateFormaConverter.differenceDateToString(
              fechaActual, fechaFinCesantia);
          //print("$dateString");
        } catch (e) {
          fechaLiteral = "$e";
        }
      } else {
        esVigente = false;
        fechaLiteral = "No tiene atencion";
      }
    } else {
      esVigente = true;
      fechaLiteral = "Indifinido";
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['codigoMatricula'] = codigoMatricula;
    data['persona'] = persona.toJson();
    return data;
  }
}
