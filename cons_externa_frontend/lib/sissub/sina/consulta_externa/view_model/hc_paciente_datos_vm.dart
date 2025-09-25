import 'package:consulta_externa/sissub/sina/consulta_externa/view_model/historia_clinica_vm.dart';
import 'package:consulta_externa/sissub/sina/providers/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sissub_commons/sissub/common/tokens/gen_tokens.dart';
import '../../model/hc_persona_paciente_dato_m.dart';

class PacienteDatosEditorVM {
  // Creating a Field/Property
  late String geekName;

  final HistoriaClinicaVM histClinicaVm;

  PacienteDatosEditorVM({required this.histClinicaVm}) {
    //loadPersonData();
  }
  ValueNotifier<String> pacienteIdValNot =
      ValueNotifier(GenTokens.GenericTokens);
  set pacienteId(String value) {
    if (value == pacienteIdValNot.value) {
      return;
    }
    pacienteIdValNot.value = value;
    loadPersonData();
  }

  String get pacienteId {
    return pacienteIdValNot.value;
  }

  final ValueNotifier<PerPersonaPacienteNaturalM> _pacienteDatos =
      ValueNotifier(PerPersonaPacienteNaturalM.PerPersonaPacienteM());

  ValueNotifier<PerPersonaPacienteNaturalM> get pacienteDatosVn =>
      _pacienteDatos;

  PerPersonaPacienteNaturalM get pacienteDatos => _pacienteDatos.value;

  set pacienteDatos(PerPersonaPacienteNaturalM value) {
    _pacienteDatos.value = value;
  }

  loadPersonData() async {
    if (pacienteId.isEmpty || pacienteId == GenTokens.GenericTokens) {
      pacienteDatos = PerPersonaPacienteNaturalM.Empty();
      return;
    }
    //Busqueda del los servicios.
    try {
      Map<String, dynamic> params = {};
      params["pacienteIdP"] = pacienteId;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                query findPatientServ ($pacienteIdP:UUID!){
                personaNatural(where: { id: { eq: $pacienteIdP } }) {
                  apMaterno
                  apPaterno
                  hcCodigo
                  dirParticular
                  docIdentidad
                  docIdentidadComp
                  docIdentidadExpId
                  entidadId
                  fechaNac
                  id
                  lugarNacimientoId
                  medCondicionMedica
                  sexoId
                  hcTipoSangreId
                  entidad {
                    descripcion
                    nombre
                  }
                }
              }
            '''),
            ),
          );

      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List? res = result.data?['personaNatural'];

        if (res == null || res.isEmpty) {
          pacienteDatos = PerPersonaPacienteNaturalM.Empty();
          return;
        }
        List<PerPersonaPacienteNaturalM> items =
            res.map((e) => PerPersonaPacienteNaturalM?.fromJson(e)).toList();
        if (items.isEmpty) {
          pacienteDatos = PerPersonaPacienteNaturalM.Empty();
          return;
        }
        pacienteDatos = items.first;
      }
    } catch (error) {
      pacienteDatos = PerPersonaPacienteNaturalM.Empty();
    }
  }

  // Creating the getter method
  // to get input from Field/Property
  String get getName {
    return geekName;
  }

  // Creating the setter method
  // to set the input in Field/Property
  set setName(String name) {
    geekName = name;
  }

  @override
  saveEditedData() {
    // TODO: implement saveEditedData

    throw UnimplementedError();
  }

  @override
  saveNewData() {
    // TODO: implement saveNewData
    throw UnimplementedError();
  }

  @override
  void loadMasterList() {}

  @override
  cancelEditionData() {
    // TODO: implement cancelEditionData
    throw UnimplementedError();
  }

  @override
  editRecord() {
    // TODO: implement editRecord
    throw UnimplementedError();
  }

  @override
  PerPersonaPacienteNaturalM addNewRecord() {
    // TODO: implement addNewRecord
    throw UnimplementedError();
  }
}
