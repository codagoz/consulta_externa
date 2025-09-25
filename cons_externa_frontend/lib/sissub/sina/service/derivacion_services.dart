import 'package:sissub_commons/sissub/common/model/message/message_base_m.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../common/shared/derivaciones_model.dart';
import '../common/shared/detalle_derivacion_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../common/shared/proveedores_model.dart';
import '../token/derivacion_urls.dart';

class DerivacionServices {
  Future<MessageBaseM<List<DerivacionM>>> getDerivacion() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {"Authorization": "Bearer $accesToken"};

    final response = await http.get(Uri.parse(DerivacionUrl.getDerivacionById),
        headers: herders);

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      List derivaciones = datosDB['data'];
      List<DerivacionM> derivacionesList = List.empty(growable: true);
      for (var espe in derivaciones) {
        List detalles = espe['Detalles'];
        List<DetalleDerivacionM> detallesList = List.empty(growable: true);
        for (var det in detalles) {
          //detallesList.add(DetalleDerivacionM.from(det));
        }
        var derivacion = DerivacionM.fromJson(espe);
        derivacion.detalle = detallesList;
        derivacionesList.add(derivacion);
      }
      MessageBaseM<List<DerivacionM>> respuesta = MessageBaseM(
          data: derivacionesList,
          typeMsg: datosDB['typeMsg'],
          message: datosDB['Message']);
      return respuesta;
    } else {
      return Future.error(response.body);
    }
  }

  Future<MessageBaseM<List<ProveedorM>>> getProveedores(
      int derivacionId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {"Authorization": "Bearer $accesToken"};

    final queryParameters = {'derivacionId': derivacionId.toString()};

    var urlParma = Uri.parse(DerivacionUrl.getProveedorByEspecialidad);

    var newUrl = urlParma.replace(queryParameters: queryParameters);

    final response = await http.get(newUrl, headers: herders);

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      List fichas = datosDB['data'];
      List<ProveedorM> especialidades = List.empty(growable: true);
      for (var espe in fichas) {
        ProveedorM fechas = (ProveedorM.fromJson(espe));
        especialidades.add(fechas);
      }
      MessageBaseM<List<ProveedorM>> respuesta = MessageBaseM(
          data: especialidades,
          typeMsg: datosDB['typeMsg'],
          message: datosDB['Message']);
      return respuesta;
    } else {
      throw Exception(response.body);
    }
  }

  Future<MessageBaseM<DerivacionM>> updateDerivacion(
      DerivacionM derivacion) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {
      "Authorization": "Bearer $accesToken",
      "Content-Type": "application/json; charset=UTF-8"
    };

    var url = Uri.parse(DerivacionUrl.updateDerivacion);
    var objBody = {
      'Id': derivacion.id,
      'PacienteId': derivacion.pacienteId,
      'FechaOrdenMedico': derivacion.fechaOrdenMedico.toString(),
      'Diagnostico': derivacion.diagnostico,
      'ProveedorId': derivacion.proveedor,
      'ProveedorDesc': derivacion.proveedorDesc
    };

    //var newUrl = urlParma.replace(queryParameters: queryParameters);

    final response =
        await http.post(url, headers: herders, body: jsonEncode(objBody));

    // return UserResponse.fromJson(
    //     json.decode(response.body),
    //   );

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      var messager = datosDB['data'];

      // List<FichasM> especialidades = List.empty(growable: true);

      MessageBaseM<DerivacionM> respuesta = MessageBaseM(
          data: DerivacionM.fromJson(messager),
          typeMsg: datosDB['typeMsg'],
          message: datosDB['Message']);
      return respuesta;
    } else {
      throw Exception(response.body);
    }
  }
}
