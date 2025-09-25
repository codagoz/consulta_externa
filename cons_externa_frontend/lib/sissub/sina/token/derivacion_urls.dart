import 'base_url.dart';

class DerivacionUrl {
  static String baseUrl = BaseUrl().baseUrl;
  static String getPacienteDerivacionTks = '/api/PacienteDerivacionTks';
  static String getDerivacionById =
      '$baseUrl$getPacienteDerivacionTks/GetDerivacionByPacienteId';

  static String getProveedorByEspecialidad =
      '$baseUrl$getPacienteDerivacionTks/GetProveedoreByEspecialidId';

  static String updateDerivacion =
      "$baseUrl$getPacienteDerivacionTks/UpdaDerivacion";
}
