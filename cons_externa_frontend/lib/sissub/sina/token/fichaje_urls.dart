import 'base_url.dart';

class FichajeUrl {
  static String baseUrl = BaseUrl().baseUrl;
  static String getEspecialidades =
      baseUrl + '/api/FichaPacienteTks/GetEspecialidadFichaList';
  static String fichaPacienteTks = '/api/FichaPacienteTks';
  static String getAllFechasPacientes = 'GetAllFichaPacienteEditorMsgListServ';

  static String GenerarFichaPacientePdv =
      '${BaseUrl().baseUrl}/api/FichaPacienteTks/GenerarFichaPacientePdv';

  static String guardarFichaDePaciente = "GuardarFichaDePaciente";
  static String getFichaPaciente = "/GetFichaPacienteList";

  static String quitarMisFichasPaciente = "/QuitarMisFichasPaciente";

  static String getFileFromServer = "${BaseUrl().baseUrl}/api/FilesTks/GetFile";
}
