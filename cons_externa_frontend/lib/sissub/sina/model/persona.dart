import 'package:consulta_externa/sissub/sina/model/entidad.dart';
import 'package:sissub_commons/sissub/common/utils/date_format_converter.dart';

class Persona {
  late String id;
  late String? apPaterno;
  late String? apMaterno;
  late Entidad entidad;
  DateTime? fechaNac;
  String? docIdentidad;
  Persona({required this.id, required this.entidad});

  Persona.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    apPaterno = json['apPaterno'];
    apMaterno = json['apMaterno'];
    fechaNac = json['fechaNac'] == null
        ? json['fechaNac']
        : DateFormaConverter.parseStringToDateyyyyMMdd(json['fechaNac']);
    entidad = Entidad.fromJson(json['entidad']);
    docIdentidad = json['docIdentidad'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['apPaterno'] = apPaterno;
    data['apMaterno'] = apMaterno;
    data['entidad'] = entidad.toJson();
    return data;
  }
}
