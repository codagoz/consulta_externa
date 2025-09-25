import 'package:consulta_externa/sissub/sina/model/clasificador_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_consulta_externa_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_list_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_laboratorio_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_receta_medica_m.dart';
import 'package:consulta_externa/sissub/sina/model/med_diagnostico_cie_m.dart';
import 'package:consulta_externa/sissub/sina/model/med_evolucion_clinica_diag_cie_m.dart';
import 'package:consulta_externa/sissub/sina/model/persona_medico_dato_m.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/tokens/evol_clinica_tipo_consulta_tks.dart';
import 'package:sissub_commons/sissub/common/tokens/gen_tokens.dart';
import 'package:sissub_commons/sissub/common/tokens/persona_etiqueta_tks.dart';
import 'package:sissub_commons/sissub/common/utils/respuesta_gql.dart';
import '../../providers/auth_service.dart';
import 'historia_clinica_vm.dart';

class HcConsultaMedicaEditorVM {
  final HistoriaClinicaVM histClinicaVm;
  final List<HcConsultaExternaM> diagnosticoCieBaseList =
      List.empty(growable: true);

  HcConsultaMedicaEditorVM({required this.histClinicaVm}) {
    loadTipoConsultaList();
  }

  ValueNotifier<bool> isEditing = ValueNotifier(false);

  ValueNotifier<bool> isNewRecord = ValueNotifier(false);

  final ValueNotifier<dynamic> _clinicEvolVal =
      ValueNotifier(HcEvolClinicaListM.empty());

  set clinicEvolData(dynamic value) {
    if (value == _clinicEvolVal.value) {
      return;
    }
    _clinicEvolVal.value = value;
    loadEvolucionClinica();
  }

  dynamic get clinicEvolData {
    return _clinicEvolVal.value;
  }

  ValueNotifier<HcConsultaExternaM> consultaDatosVN =
      ValueNotifier(HcConsultaExternaM.empty());

  ValueNotifier<HcConsultaExternaM> get pacienteDatosVn => consultaDatosVN;

  set pacienteDatosVn(ValueNotifier<HcConsultaExternaM> value) {
    consultaDatosVN = value;
  }

  HcConsultaExternaM get consultaDatos => consultaDatosVN.value;

  set consultaDatos(HcConsultaExternaM value) {
    consultaDatosVN.value = value;
    consultaDatosVN.notifyListeners();
    isEditing.value = value.isEditing ?? false;
  }

  final ValueNotifier<List<MedEvolucionClinicaDiagCieM>>
      evolClinicaDiagnosticoCieList = ValueNotifier(List.empty(growable: true));

  set evolClinicaDiagCie(MedEvolucionClinicaDiagCieM value) {
    evolClinicaDiagnosticoCieList.value.add(value);
    evolClinicaDiagnosticoCieList.notifyListeners();
  }

  final ValueNotifier<List<HcRecetaMedicaM>> recetaList =
      ValueNotifier(List.empty(growable: true));
  final ValueNotifier<ClasificadorDetM?> selectedTipoRegistro =
      ValueNotifier<ClasificadorDetM?>(null);

  bool tipoConsultaLoaded = false;
  void loadSelectedTipoRegistro() {
    if (tipoConsultaLoaded || _isLoadingTipoConsulta) {
      return;
    }
    for (int i = 0; i < tipoConsultaList.length; i++) {
      if (tipoConsultaList[i].id == consultaDatos.tipoRegistroId) {
        selectedTipoRegistro.value = tipoConsultaList[i];
        tipoConsultaLoaded = true;
        break;
      }
    }
  }

  void addNewReceta() {
    HcRecetaMedicaM value = HcRecetaMedicaM.empty();
    recetaList.value.add(value);
    recetaList.notifyListeners();
  }

  final ValueNotifier<List<HcLaboratorioM>> laboratorioList =
      ValueNotifier(List.empty(growable: true));

  void addLaboratory() {
    HcLaboratorioM value = HcLaboratorioM.empty();
    value.id = GenTokens.GenericTokens;
    value.pacienteId = consultaDatos.pacienteId;
    laboratorioList.value.add(value);
    laboratorioList.notifyListeners();
  }

  static List<ClasificadorDetM> tipoConsultaList =
      List.empty(growable: true); // Option 2
  static bool _isLoadingTipoConsulta = false;

  Future<void> loadTipoConsultaList() async {
    if (tipoConsultaList.isNotEmpty || _isLoadingTipoConsulta) {
      return;
    }

    _isLoadingTipoConsulta = true; // Set the flag before starting
    //Busqueda del los servicios.
    try {
      Map<String, dynamic> params = {};
      params["clasificadorIdP"] = EvolClinicaTipoConsultaTks.id;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                  query findClasificadorDetList($clasificadorIdP: UUID!) {
                    sisClasificadorDet(
                      where: { sisClasificadorId: { eq: $clasificadorIdP } }
                    ) {
                      id
                      nombre
                      sisClasificadorId
                      descripcion
                      codigo
                    }
                  }
                   '''),
            ),
          );
      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        dynamic res = result.data?['sisClasificadorDet'];
        //res = res[0] as Map<String, dynamic>;
        if (res == null || res.isEmpty) {
          return;
        }
        List<ClasificadorDetM> items = ClasificadorDetM.fromMapJson(res).items;
        tipoConsultaList.addAll(items);
        return;
      }
    } catch (error) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage, msg: error.toString());

      return;
    } finally {
      _isLoadingTipoConsulta = false; // Reset flag
      loadSelectedTipoRegistro();
    }
  }

  loadEvolucionClinica() async {
    isEditing.value = clinicEvolData["id"] == GenTokens.GenericTokens;
    if (isEditing.value) {
      consultaDatos = HcConsultaExternaM.empty();
      consultaDatos.tipoRegistroId = EvolClinicaTipoConsultaTks.consulta_nueva;
      consultaDatos.id = GenTokens.GenericTokens;
      consultaDatos.pacienteId =
          clinicEvolData["pacienteId"] ?? GenTokens.GenericTokens;
      consultaDatos.fechaConsulta = DateTime.now().toUtc();
    } else {
      try {
        Map<String, dynamic> params = {};
        params["registroIdParam"] = clinicEvolData["id"];
        QueryResult result = await AuthService().clientToQuery()!.query(
              QueryOptions(
                fetchPolicy: FetchPolicy.noCache,
                variables: params,
                document: gql(r'''
                    query findHistoriaClinicaById($registroIdParam: UUID!) {
                          evolucionClinicaPlain(where: { id: { eq: $registroIdParam } }) {
                            id
                            creadorId
                            creadorDesc
                            creadorFecha
                            tipoRegistro {
                              codigo
                              descripcion
                              id
                              nombre
                            }
                            medEvolucionClinicaDignosticoCies {
                              activo
                              creadorDesc
                              creadorFecha
                              creadorId
                              id
                              medDiagnosticoCieDesc
                              medDiagnosticoCieId
                              medEvolucionClinicaId
                              modificadorDesc
                              modificadorFecha
                              modificadorId
                            }
                            codigo
                            fechaDoc
                            pacienteId
                            tipoRegistroId
                            tipoRegistroDesc
                            medicoDesc
                            medicoId
                            datosEvolucion
                          }
                        }
              '''),
              ),
            );
        if (result.hasException) {
          throw Exception(result.exception);
        } else {
          dynamic res = result.data?['evolucionClinicaPlain'];
          res = res[0] as Map<String, dynamic>;
          if (res == null || res.isEmpty) {
            return List<MedDiagnosticoCieM>.empty();
          }
          var items = HcConsultaExternaM.fromJson(res);
          consultaDatos = items;
          //removemos todos los itemas de consultaDatos.medEvolucionClinicaDignosticoCies que no tienen propiedad activo=true.
          consultaDatos.medEvolucionClinicaDignosticoCies
              .removeWhere((element) {
            return element.activo == false;
          });
          evolClinicaDiagnosticoCieList.value =
              consultaDatos.medEvolucionClinicaDignosticoCies;

          evolClinicaDiagnosticoCieList.notifyListeners();
          return;
        }
      } catch (error) {
        histClinicaVm.showMessage(
            msgType: MessageInfo.errorMessage, msg: error.toString());

        return List<MedDiagnosticoCieM>.empty();
      }
    }
  }

  Future<List<PersonaMedicoDatoM>> loadPersonaMedicos(String param) async {
    //Busqueda del los servicios.
    try {
      Map<String, dynamic> params = {};
      params["paramP"] = param;
      params["etiquetaIdP"] = PersonaEtiquetaTks.medicoGeneral;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                 query findPersonaMedico($paramP: String, $etiquetaIdP: UUID!) {
                  personaNatural(
                    where: {
                      entidad: {
                        descripcion: { contains: $paramP }
                        perEntidadEtiqueta: { some: { etiquetaId: { eq: $etiquetaIdP } } }
                      }
                    }
                  ) {
                    apMaterno
                    apPaterno
                    hcCodigo
                    dirParticular
                    docIdentidad
                    docIdentidadComp
                    docIdentidadExpDesc
                    docIdentidadExpId
                    entidadId
                    fechaNac
                    id
                    lugarNacimientoDesc
                    lugarNacimientoId
                    medCondicionMedica
                    sexoDesc
                    sexoId
                    hcTipoSangreDesc
                    hcTipoSangreId
                    entidad {
                      perEntidadEtiqueta {
                        etiquetaId
                        etiquetaDesc
                      }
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
        List<dynamic>? res = result.data?['personaNatural'];
        if (res == null || res.isEmpty) {
          return List<PersonaMedicoDatoM>.empty();
        }

        var items = res
            .whereType<
                Map<String,
                    dynamic>>() // Filtramos solo los elementos que son Map
            .map((map) => PersonaMedicoDatoM.fromJson(
                map)) // Convertimos cada Map a PersonaMedicoDatoM
            .toList();
        return items;
        //return List<PersonaMedicoDatoM>.empty();
      }
    } catch (error) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage, msg: error.toString());

      return List<PersonaMedicoDatoM>.empty();
    }
  }

  Future<List<MedDiagnosticoCieM>> loadDiagInternacionCie(String param) async {
    //Busqueda del los servicios.
    diagnosticoCieBaseList.clear();
    try {
      Map<String, dynamic> params = {};
      params["paramP"] = param;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                query findDiagnosticoCieServ($paramP: String) {
                  findClasifIntEnfermedades(
                    where: { codigo: { contains: $paramP }, or: { descipcion: { contains: $paramP } } }
                    ) {
                      codigo
                      descipcion
                      id
                  }
                }
            '''),
            ),
          );
      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List<dynamic>? res = result.data?['findClasifIntEnfermedades'];
        if (res == null || res.isEmpty) {
          return List<MedDiagnosticoCieM>.empty();
        }
        var items = res
            .whereType<
                Map<String,
                    dynamic>>() // Filtramos solo los elementos que son Map
            .map((map) => MedDiagnosticoCieM.fromJson(
                map)) // Convertimos cada Map a PersonaMedicoDatoM
            .toList();
        return items;
      }
    } catch (error) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage, msg: error.toString());

      return List<MedDiagnosticoCieM>.empty();
    }
  }

  @override
  saveEditedData() {
    isEditing.value = false;
  }

  @override
  saveNewData() async {
    consultaDatos.tipoRegistroId = selectedTipoRegistro.value?.id;
    consultaDatos.tipoRegistroDesc = selectedTipoRegistro.value?.descripcion;
    if (consultaDatos.tipoRegistroId == null) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes seleccionar un tipo de consulta.");
      return null;
    }
    if (consultaDatos.datosEvolucion.motivoConsulta.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un motivo de consulta.");
      return null;
    }
    if (consultaDatos.datosEvolucion.examenFisico.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un detalle del examen físico.");
      return null;
    }
    if (consultaDatos.datosEvolucion.diagnosticoExt.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un diagnóstico.");
      return null;
    }
    if (consultaDatos.datosEvolucion.tratamiento.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un tratamiento.");
      return null;
    }
    if (consultaDatos.datosEvolucion.recomendaciones.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar recomendación.");
      return null;
    }
    if (consultaDatos.datosEvolucion.observaciones.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar observaciones.");
      return null;
    }
    if (evolClinicaDiagnosticoCieList.value.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "La consulta debe tener al menos un diagnósitco CIE.");
      return null;
    }
    consultaDatos.codigo = "000000";
    consultaDatos.pacienteId = histClinicaVm.codigoPaciente;
    consultaDatos.creadorFecha = DateTime.now().toUtc();
    consultaDatos.medEvolucionClinicaDignosticoCies =
        evolClinicaDiagnosticoCieList.value;
    String querySave = r'''
      mutation saveMedicalEvolution($inputConsultaVar: ConsultaMInput!)
      {
            saveMedicalEvolution(inputConsultaMut: $inputConsultaVar){
              msgType,
              msg,
              dataResult{
              id,
              codigo,
              }
            }
            }
      ''';
    try {
      QueryResult result = await AuthService().clientToQuery()!.mutate(
            MutationOptions(
              fetchPolicy: FetchPolicy.noCache,
              document: gql(querySave),
              variables: {"inputConsultaVar": consultaDatos.toJson()},
            ),
          );

      if (result.hasException) {
        histClinicaVm.showMessage(
            msgType: MessageInfo.errorMessage, msg: result.toString());
      } else {
        var fromJson = MessageInfo.fromJson(
            result.data?["saveMedicalEvolution"] as Map<String, dynamic>);
        if (fromJson.msgType == MessageInfo.errorMessage) {
          histClinicaVm.showMessage(
              msgType: MessageInfo.errorMessage, msg: fromJson.msg);
          return null;
        }
        histClinicaVm.showMessage(msgType: fromJson.msgType, msg: fromJson.msg);

        isEditing.value = false;
        return HcEvolClinicaListM.fromJson(
            fromJson.dataResult as Map<String, dynamic>);
      }
    } catch (error) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage, msg: error.toString());
      //throw Exception(error);
    }
  }

  @override
  cancelEditionData() {
    isEditing.value = false;
  }

  @override
  editRecord() {
    isEditing.value = true;
    loadSelectedTipoRegistro();
  }

  Future<HcEvolClinicaListM?> addNewRecord() async {
    if (consultaDatos.datosEvolucion.motivoConsulta.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un motivo de consulta.");
      return null;
    }
    if (consultaDatos.datosEvolucion.examenFisico.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un detalle del examen físico.");
      return null;
    }
    if (consultaDatos.datosEvolucion.diagnosticoExt.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un diagnóstico.");
      return null;
    }
    if (consultaDatos.datosEvolucion.tratamiento.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar un tratamiento.");
      return null;
    }
    if (consultaDatos.datosEvolucion.recomendaciones.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar recomendación.");
      return null;
    }
    if (consultaDatos.datosEvolucion.observaciones.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "Debes agregar observaciones.");
      return null;
    }
    if (evolClinicaDiagnosticoCieList.value.isEmpty) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "La consulta debe tener al menos un diagnósitco CIE.");
      return null;
    }

    String querySave = r'''
      mutation saveMedicalEvolution($inputConsultaVar: ConsultaM!)
      {
          createMedicalAppointment(inputConsulta: $inputConsultaVar){
            msgType,
            msg,
            dataResult{
            id,
            almacenId,
            codigo,
            observaciones,
            receptorId
            }
          }
            }
      ''';
    try {
      QueryResult result = await AuthService().clientToQuery()!.mutate(
            MutationOptions(
              fetchPolicy: FetchPolicy.noCache,
              document: gql(querySave),
              variables: {"inputConsultaVar": consultaDatos.toJson()},
            ),
          );

      if (result.hasException) {
        histClinicaVm.showMessage(
            msgType: MessageInfo.errorMessage, msg: result.toString());
      } else {
        var fromJson = MessageInfo.fromJson(
            result.data?["createMedicalAppointment"] as Map<String, dynamic>);
        if (fromJson.msgType == MessageInfo.errorMessage) {
          histClinicaVm.showMessage(
              msgType: MessageInfo.errorMessage, msg: fromJson.msg);
          return null;
        }
        histClinicaVm.showMessage(msgType: fromJson.msgType, msg: fromJson.msg);
        return HcEvolClinicaListM.fromJson(
            fromJson.dataResult as Map<String, dynamic>);
      }
    } catch (error) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage, msg: error.toString());
      //throw Exception(error);
    }
  }

  void addNewDiagnostic() {
    evolClinicaDiagCie = (MedEvolucionClinicaDiagCieM.empty());
  }

  void removeDiagnosticoAt(int i) {
    evolClinicaDiagnosticoCieList.value.removeAt(i);
    evolClinicaDiagnosticoCieList.notifyListeners();
  }

  void addDiagnosticoAt(MedDiagnosticoCieM medDiag) {
    MedEvolucionClinicaDiagCieM medEvolClinicaId =
        new MedEvolucionClinicaDiagCieM();
    medEvolClinicaId.medDiagnosticoCieId = medDiag.id;
    medEvolClinicaId.medDiagnosticoCieDesc = medDiag.codigo;
    medEvolClinicaId.id = GenTokens.GenericTokens;
    medEvolClinicaId.medEvolucionClinicaId = GenTokens.GenericTokens;
    evolClinicaDiagnosticoCieList.value.add(medEvolClinicaId);
    evolClinicaDiagnosticoCieList.notifyListeners();
  }

  void changeDiagnosticoAt(MedEvolucionClinicaDiagCieM? data, int i) {
    evolClinicaDiagnosticoCieList.value.removeAt(i);
    if (data == null) {
      evolClinicaDiagnosticoCieList.value
          .add(MedEvolucionClinicaDiagCieM.empty());
    } else {
      evolClinicaDiagnosticoCieList.value.add(data);
    }
    evolClinicaDiagnosticoCieList.notifyListeners();
  }

  void removeLaboratorioAt(int index) {}

  void addSignosVitales() {}
}
