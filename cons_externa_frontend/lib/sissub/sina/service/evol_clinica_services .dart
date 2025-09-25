import 'package:shared_preferences/shared_preferences.dart';
import 'package:sissub_commons/sissub/common/model/message/message_base_m.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../common/shared/especialidad_model.dart';
import '../common/shared/ficha_colsultorio.dart';
import '../common/shared/fichas_model.dart';
import '../common/shared/horarios_atencion.dart';
import '../token/fichaje_urls.dart';
import '../token/horarios_url.dart';

class EvolucionClinicaServices {
  static final EvolucionClinicaServices _instance =
      EvolucionClinicaServices._internal();

  // using a factory is important
  // because it promises to return _an_ object of this type
  // but it doesn't promise to make a new one.
  factory EvolucionClinicaServices() {
    return _instance;
  }

  // This named constructor is the "real" constructor
  // It'll be called exactly once, by the static property assignment above
  // it's also private, so it can only be called in this class
  EvolucionClinicaServices._internal() {
    // initialization logic
  }

  Future<MessageBaseM<List<EspecialidadM>>> getEspecialidad() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {"Authorization": "Bearer $accesToken"};

    final response = await http.get(Uri.parse(FichajeUrl.getEspecialidades),
        headers: herders);

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      if (datosDB == null) {
        throw Exception("No hay especialidades habilitadas");
      }
      List getEspecialidades = datosDB['Data'];
      List<EspecialidadM> especialidades = List.empty(growable: true);
      for (var espe in getEspecialidades) {
        especialidades.add(EspecialidadM.fromJson(espe));
      }
      var datosTm = datosDB['TypeMsg'];
      var datosMsj = datosDB['Message'] ?? "";

      MessageBaseM<List<EspecialidadM>> respuesta = MessageBaseM(
          typeMsg: datosTm, message: datosMsj, data: especialidades);
      return respuesta;
    } else {
      throw Exception(response.body);
    }
  }

  Future<Response> getFilePdv(int fichaId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {
      "Authorization": "Bearer $accesToken",
      'Content-Type': 'application/pdf'
    };

    Uri urlString =
        Uri.parse("${FichajeUrl.GenerarFichaPacientePdv}/$fichaId/10000");
    var data = await http.get(urlString, headers: herders);
    return data;
    // final raf = file
  }

  Future<MessageBaseM<List<HorariosM>>> getHorarios(int especialiadId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {"Authorization": "Bearer $accesToken"};

    final response = await http.get(
        Uri.parse(HorariosUrl.baseUrl +
            HorariosUrl.horarioAtencionTks +
            '/$especialiadId/' +
            HorariosUrl.getHorariosByEspecialidad),
        headers: herders);

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      List horariosAtencion = datosDB['Data'];
      List<HorariosM> especialidades = List.empty(growable: true);
      for (var espe in horariosAtencion) {
        var medico = espe['Medico'];
        var nombreMedico = medico['PersonaDesc'];
        var medicoId = medico['Id'];
        HorariosM horario = (HorariosM.fromJson(espe));
        horario.nombreMedico = nombreMedico;
        horario.medicoId = medicoId;
        especialidades.add(horario);
      }
      var datosTm = datosDB['TypeMsg'];
      var datosMsj = datosDB['Message'] ?? "";
      MessageBaseM<List<HorariosM>> respuesta = MessageBaseM(
          data: especialidades, typeMsg: datosTm, message: datosMsj);
      return respuesta;
    } else {
      throw Exception(response.body);
    }
  }

  Future<MessageBaseM<List<FichasM>>> getFichas(int horarioId, int date) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('accesToken');
      String accesToken = token ?? '';

      Map<String, String> herders = {"Authorization": "Bearer $accesToken"};

      final queryParameters = {'fechaP': date.toString()};

      var urlParma = Uri.parse(FichajeUrl.baseUrl +
          FichajeUrl.fichaPacienteTks +
          '/$horarioId/' +
          FichajeUrl.getAllFechasPacientes);

      var newUrl = urlParma.replace(queryParameters: queryParameters);

      final response = await http.get(newUrl, headers: herders);

      if (response.statusCode == 200) {
        var datosDB = jsonDecode(response.body);
        if (datosDB['Data'] != null) {
          List fichas = datosDB['Data'];
          List<FichasM> especialidades = List.empty(growable: true);
          if (fichas.isEmpty) {
            throw Exception("No hay fichas para la fecha seleccionada");
          }

          for (var espe in fichas) {
            FichasM fechas = (FichasM.fromJson(espe));
            especialidades.add(fechas);
          }
          var datosTm = datosDB['TypeMsg'];
          var datosMsj = datosDB['Message'] ?? "";
          MessageBaseM<List<FichasM>> respuesta = MessageBaseM(
              data: especialidades, typeMsg: datosTm, message: datosMsj);
          return respuesta;
        } else {
          throw Exception("No hay fichas para la fecha seleccionada");
        }
      } else {
        throw Exception(response.body);
      }
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  Future<MessageBaseM<List<FichasM>>> getMisFichas() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {"Authorization": "Bearer $accesToken"};

    //final queryParameters = {'fechaP': date.toString()};

    var urlParma = Uri.parse(FichajeUrl.baseUrl +
        FichajeUrl.fichaPacienteTks +
        FichajeUrl.getFichaPaciente);

    // var newUrl = urlParma.replace(queryParameters: queryParameters);

    final response = await http.get(urlParma, headers: herders);

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      List fichas = datosDB['Data'];
      List<FichasM> fichasList = List.empty(growable: true);
      for (var espe in fichas) {
        FichasM fechas = (FichasM.fromJson(espe));
        fichasList.add(fechas);
      }
      var datosTm = datosDB['TypeMsg'];
      var datosMsj = datosDB['Message'] ?? "";
      MessageBaseM<List<FichasM>> respuesta =
          MessageBaseM(data: fichasList, typeMsg: datosTm, message: datosMsj);
      return respuesta;
    } else {
      throw Exception(response.body);
    }
  }

  Future<MessageBaseM<FichaConsultorioM>> saveFichas(
      FichaConsultorioM ficha) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {
      "Authorization": "Bearer $accesToken",
      "Content-Type": "application/json; charset=UTF-8"
    };

    Map<String, String> body = {
      'FechaHoraAtencion': ficha.fechaHoraAtencion.toString(),
      'HorarioConsultaId': ficha.horaInicioConsultaId.toString(),
      'Numero': ficha.numero.toString(),
      'OrigenTipoId': '10203',
      'Descripcion': 'web'
    };

    // final queryParameters = {'fechaP': 'test'};

    var url = Uri.parse(FichajeUrl.baseUrl +
        FichajeUrl.fichaPacienteTks +
        '/' +
        FichajeUrl.guardarFichaDePaciente);

    //var newUrl = urlParma.replace(queryParameters: queryParameters);

    final response =
        await http.post(url, headers: herders, body: jsonEncode(body));

    // return UserResponse.fromJson(
    //     json.decode(response.body),
    //   );

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      var fichaConsultorio = datosDB['Data'];
      FichaConsultorioM fichaConsul =
          FichaConsultorioM.fromJson(fichaConsultorio);
      // List<FichasM> especialidades = List.empty(growable: true);

      var datosTm = datosDB['TypeMsg'];
      var datosMsj = datosDB['Message'] ?? "";
      MessageBaseM<FichaConsultorioM> respuesta =
          MessageBaseM(data: fichaConsul, typeMsg: datosTm, message: datosMsj);
      return respuesta;
    } else {
      return Future.error(response.body);
    }
  }

  Future<MessageBaseM> borrarFicha(FichasM ficha) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('accesToken');
    String accesToken = token ?? '';

    Map<String, String> herders = {
      "Authorization": "Bearer $accesToken",
      "Content-Type": "application/json; charset=UTF-8"
    };

    // Map<String, String> body = {
    //   'FechaHoraAtencion': ficha.fechaHoraAtencion.toString(),
    //   'HorarioConsultaId': ficha.horaInicioConsultaId.toString(),
    //   'Numero': ficha.numero.toString(),
    //   'OrigenTipoId': '10203',
    //   'Descripcion': 'web'
    // };

    // final queryParameters = {'fechaP': 'test'};

    var url = Uri.parse(FichajeUrl.baseUrl +
        FichajeUrl.fichaPacienteTks +
        FichajeUrl.quitarMisFichasPaciente);
    var bodydos = {
      'Message': {'Message': 'prueba'},
      'ObjResult': ficha.id
    };

    //var newUrl = urlParma.replace(queryParameters: queryParameters);

    final response =
        await http.post(url, headers: herders, body: jsonEncode(bodydos));

    // return UserResponse.fromJson(
    //     json.decode(response.body),
    //   );

    if (response.statusCode == 200) {
      var datosDB = jsonDecode(response.body);
      var messager = datosDB['Message'];

      // List<FichasM> especialidades = List.empty(growable: true);

      var datosTm = messager['Type'];
      var datosMsj = messager['Message'] ?? "";
      MessageBaseM respuesta =
          MessageBaseM(typeMsg: datosTm, data: messager, message: datosMsj);
      return respuesta;
    } else {
      // var datosDB = jsonDecode(response.body);
      throw Exception(response.body);
    }
  }
}
