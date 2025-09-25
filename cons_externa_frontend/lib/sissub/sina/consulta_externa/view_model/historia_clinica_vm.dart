import 'dart:convert';

import 'package:consulta_externa/sissub/sina/consulta_externa/view_model/hc_paciente_datos_vm.dart';
import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_list_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_persona_paciente_dato_m.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/tokens/evol_clinica_tipo_consulta_tks.dart';
import 'package:sissub_commons/sissub/common/tokens/gen_tokens.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_list_view_i.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_list_vm.dart';
import '../../model/hc_consulta_externa_m.dart';
import '../../providers/auth_service.dart';

class HistoriaClinicaVM<ViewI extends PanelListViewI>
    extends PanelListVm<HcConsultaExternaM, ViewI> {
  // Creating a Field/Property
  late String geekName;

  late String _codigoPacienteV = "";

  final ValueNotifier<PerPersonaPacienteNaturalM> personaPacienteNaturalV =
      ValueNotifier(PerPersonaPacienteNaturalM.Empty());

  final ValueNotifier<List<dynamic>> evolClinicaList =
      ValueNotifier(List.empty(growable: true));

  late PacienteDatosEditorVM _pacienteDatosVm;

  PacienteDatosEditorVM get pacienteDatosVm => _pacienteDatosVm;

  set pacienteDatosVm(PacienteDatosEditorVM value) {
    _pacienteDatosVm = value;
  }

  PerPersonaPacienteNaturalM get pacienteDatos =>
      _pacienteDatosVm.pacienteDatos;

  set pacienteDatos(PerPersonaPacienteNaturalM value) {
    _pacienteDatosVm.pacienteDatos = value;
  }

  set codigoPacienteV(String value) {
    _codigoPacienteV = value;
  }

  set evolClinicaDatos(dynamic value) {
    evolClinicaList.value.clear();
    evolClinicaList.value.add(value);
    codigoPaciente = value["id"] as String;
    value["tipoRegistroId"] = GenTokens.GenericTokens;
    loadMasterList();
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

  String get codigoPaciente {
    return _codigoPacienteV;
  }

  set codigoPaciente(String codigo) {
    this._codigoPacienteV = codigo;
  }

  @override
  saveEditedData() {
    // TODO: implement saveEditedData
  }

  @override
  initData() {
    // TODO: implement saveEditedData
    super.initData();
  }

  @override
  saveNewData() {
    // TODO: implement saveNewData
    throw UnimplementedError();
  }

  @override
  void loadMasterList() {
    loadList();
  }

  Future<void> loadList() async {
    //Busqueda del los servicios.
    if (codigoPaciente.isEmpty) {
      return;
    }
    try {
      Map<String, dynamic> params = {};
      params["personaIdParam"] = codigoPaciente;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                query findEvolucionClinica($personaIdParam: UUID!) {
                  evolucionClinicaPlain(
                    where: { pacienteId: { eq: $personaIdParam } }
                    order: { fechaDoc:DESC }
                  ) {
                    tipoRegistroId
                    id
                    codigo
                    fechaDoc
                    creadorId
                    creadorDesc
                  }
                }
            '''),
            ),
          );

      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List? res = result.data?['evolucionClinicaPlain'];
        if (res == null || res.isEmpty) {
          evolClinicaList.notifyListeners();
          return;
        }
        evolClinicaList.value.addAll(res);
        evolClinicaList.notifyListeners();
      }
    } catch (error) {
      return;
    }
  }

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
  HcConsultaExternaM addNewRecord() {
    // TODO: implement addNewRecord
    return HcConsultaExternaM();
  }

  final ValueNotifier<List<PerPersonaPacienteNaturalM>> personaNaturalList =
      ValueNotifier(List.empty(growable: true));

  Future<List<PerPersonaPacienteNaturalM>> findPatientList(String param) async {
    if (param.isEmpty) {
      personaNaturalList.value
          .addAll(const Iterable<PerPersonaPacienteNaturalM>.empty());
    }

    //Busqueda del los servicios.
    try {
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              document: gql("""
                query findPatientServ {
                  personaNatural {
                    apMaterno
                    apPaterno
                    docIdentidad
                    docIdentidadComp
                    id
                    entidad {
                      descripcion 
                      nombre
                    }
                  }
                }
            """),
            ),
          );

      if (result.hasException) {
        AuthService().handleGraphQlException(
            result.exception!); // Llama a tu manejador de excepciones GraphQL
        return [];
      } else {
        List? res = result.data?['personaNatural'];

        if (res == null || res.isEmpty) {
          return [];
        }
        List<PerPersonaPacienteNaturalM> items =
            res.map((e) => PerPersonaPacienteNaturalM?.fromJson(e)).toList();
        return items;
      }
    } catch (error) {
      return [];
    }
  }

  getClinicalCourse() {}

  void addNewConsultaMedica() {
    if (codigoPaciente.isEmpty) {
      //if (pacienteDatos.id == null) {
      showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Para añadir una consulta medica debes elegir a una persona.");
      return;
    }
    HcEvolClinicaListM evolClinicaM = HcEvolClinicaListM.empty();
    evolClinicaM.id = GenTokens.GenericTokens;
    evolClinicaM.tipoRegistroId = EvolClinicaTipoConsultaTks.consulta_nueva;
    evolClinicaM.personaId = codigoPaciente;
    evolClinicaM.isEditing = true;
    evolClinicaM.fechaConsulta = DateTime.now().toUtc();
    evolClinicaM.creadorFecha = DateTime.now().toUtc();
    evolClinicaList.value.insert(1, evolClinicaM.toJson());
    evolClinicaList.notifyListeners();
  }

  void addNewSignosVitales() {
    if (codigoPaciente.isEmpty) {
      //if (pacienteDatos.id == null) {
      showMessage(
          msgType: MessageInfo.errorMessage,
          msg:
              "Para añadir un registro de signos vitales debes elegir a una persona.");
      return;
    }
    HcEvolClinicaListM evolClinicaM = HcEvolClinicaListM.empty();
    evolClinicaM.id = GenTokens.GenericTokens;
    evolClinicaM.tipoRegistroId =
        EvolClinicaTipoConsultaTks.servicios_enfermeria;
    evolClinicaM.personaId = codigoPaciente;
    evolClinicaM.isEditing = true;
    evolClinicaM.fechaConsulta = DateTime.now().toUtc();
    evolClinicaM.creadorFecha = DateTime.now().toUtc();
    evolClinicaList.value.insert(1, evolClinicaM.toJson());
    evolClinicaList.notifyListeners();
  }
}
