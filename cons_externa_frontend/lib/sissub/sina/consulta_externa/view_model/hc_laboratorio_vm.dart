import 'package:consulta_externa/sissub/sina/model/hc_laboratorio_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_laboratorio_m.dart';
import 'package:flutter/foundation.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/tokens/evol_clinica_tipo_consulta_tks.dart';
import '../../model/clasificador_det_m.dart';
import '../../model/producto_servicio_m.dart';
import '../../providers/auth_service.dart';
import 'historia_clinica_vm.dart';

class LaboratorioEditorVM {
  // Creating a Field/Property
  late String geekName;
  final HistoriaClinicaVM histClinicaVm;

  ValueNotifier<bool> isEditing = ValueNotifier(false);

  ValueNotifier<bool> isNewRecord = ValueNotifier(false);

  ValueNotifier<HcLaboratorioM> selectedLaboratorioVN =
      ValueNotifier(HcLaboratorioM.empty());

  final ValueNotifier<List<HcLaboratorioDetM>> laboratorioDetalleListVN =
      ValueNotifier(List.empty(growable: true));

  List<HcLaboratorioDetM> get LaboratorioDetList =>
      laboratorioDetalleListVN.value;

  set LaboratorioDetM(HcLaboratorioDetM value) {
    laboratorioDetalleListVN.value.add(value);
    laboratorioDetalleListVN.notifyListeners();
  }

  LaboratorioEditorVM({required this.histClinicaVm}) {
    loadTipoRecetaList();
  }

  final ValueNotifier<ClasificadorDetM?> selectedTipoRegistro =
      ValueNotifier<ClasificadorDetM?>(null);

  static List<ClasificadorDetM> tipoConsultaList =
      List.empty(growable: true); // Option 2
  static bool _isLoadingTipoConsulta = false;

  Future<void> loadTipoRecetaList() async {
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
    }
  }

  HcLaboratorioM get selectedRoot => selectedLaboratorioVN!.value;

  set selectedRoot(HcLaboratorioM value) {
    selectedLaboratorioVN?.value = value;
    if (value == null || value.laboratorioDet == null) {
      laboratorioDetalleListVN.value = List.empty(growable: false);
    } else {
      laboratorioDetalleListVN.value = value.laboratorioDet!;
      if (value.id == null) {
        editRecord();
        return;
      }
      cancelEditionData();
    }
  }

  void loadSelectedTipoRegistro() {
    for (int i = 0; i < tipoConsultaList.length; i++) {
      if (tipoConsultaList[i].id ==
          selectedLaboratorioVN!.value.tipoLaboratorio?.id) {
        selectedTipoRegistro.value = tipoConsultaList[i];
        break;
      }
    }
  }

  // Creating the getter method
  // to get input from Field/Property
  String get getName {
    return geekName;
  }

  ValueNotifier<HcLaboratorioDetM> selectedDetVN =
      ValueNotifier(HcLaboratorioDetM.empty());
  HcLaboratorioDetM get selectedDet => selectedDetVN.value;
  ProductoServicioListM productoSelecionado = ProductoServicioListM.empty();
  set productoSelecionadoM(ProductoServicioListM productoSelecionadoM) {
    productoSelecionado = productoSelecionadoM;
  }

  set selectedDet(HcLaboratorioDetM selectedDet) {
    selectedDetVN.value = selectedDet;
  }

  // Creating the setter method
  // to set the input in Field/Property
  set setName(String name) {
    geekName = name;
  }

  @override
  saveEditedData() {}

  @override
  saveNewData() {}

  @override
  cancelEditionData() {
    isEditing.value = false;
  }

  @override
  editRecord() {
    // TODO: implement editRecord
    isEditing.value = true;
  }

  @override
  void loadMasterList() {
    // TODO: implement loadMasterList
  }

  void addLaboratorioDet() {
    //verifie if productoSelecionadoM is not present in recetaDetalleListVN
    if (laboratorioDetalleListVN.value
        .any((element) => element.productoId == productoSelecionado.id)) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.warnMessage,
          msg: "El producto ya se encuentra en la lista.");
      return;
    }

    laboratorioDetalleListVN.value.add(selectedDet);
    laboratorioDetalleListVN.notifyListeners();
  }

  void addNewLaboratorioDet(ProductoServicioListM productoSel) {
    //verifie if productoSelecionadoM is not present in recetaDetalleListVN
    if (laboratorioDetalleListVN.value
        .any((element) => element.productoId == productoSel.id)) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.warnMessage,
          msg: "El producto ya se encuentra en la lista.");
      return;
    }
    HcLaboratorioDetM newDet = HcLaboratorioDetM();
    newDet.productoId = productoSel.id;
    newDet.productoCodigo = productoSel.codigo;
    newDet.producto = productoSel;
    newDet.productoCodigo = productoSel.codigo;
    newDet.productoTipoDesc = productoSel.nombre;
    newDet.cantidad = 1;
    newDet.medicamentoDesc = productoSel.nombre;
    laboratorioDetalleListVN.value.add(newDet);
    laboratorioDetalleListVN.notifyListeners();
  }

  void removeLaboratorioDet(int index) {
    laboratorioDetalleListVN.value.removeAt(index);
    laboratorioDetalleListVN.notifyListeners();
  }

  Future<List<ProductoServicioListM>> loadProductoServicioList(
      String paramSearch) async {
    // find the list of LaboratorioDetList by paramSearch with graphql
    try {
      Map<String, dynamic> params = {};
      params["paramP"] = paramSearch.trim();
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                 query findProdLaboratorioDetList($paramP: String) {
                  productoServicioList(param: $paramP) {
                    codigo
                    contadorUso
                    creadorDesc
                    creadorFecha
                    creadorId
                    esServicio
                    hojaProdServicioId
                    id
                    modificadorDesc
                    modificadorFecha
                    modificadorId
                    nombre
                    padreId
                    padrePath
                    pesoOrden
                    precioBase
                    texto1
                    unidadMedidaId
                  }
                }
            '''),
            ),
          );
      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List<dynamic>? res = result.data?['productoServicioList'];
        if (res == null || res.isEmpty) {
          return List<ProductoServicioListM>.empty();
        }

        var items = res
            .whereType<
                Map<String,
                    dynamic>>() // Filtramos solo los elementos que son Map
            .map((map) => ProductoServicioListM.fromJson(
                map)) // Convertimos cada Map a PersonaMedicoDatoM
            .toList();
        return items;
        //return List<PersonaMedicoDatoM>.empty();
      }
    } catch (error) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.errorMessage, msg: error.toString());

      return List<ProductoServicioListM>.empty();
    }
  }
}
