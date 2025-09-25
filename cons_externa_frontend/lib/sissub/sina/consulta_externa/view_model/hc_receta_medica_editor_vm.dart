import 'package:consulta_externa/sissub/sina/consulta_externa/view_model/historia_clinica_vm.dart';
import 'package:consulta_externa/sissub/sina/model/compra_venta_serv_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_receta_medica_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/producto_servicio_m.dart';
import 'package:flutter/foundation.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/tokens/receta_medica_tipo_consulta_tks.dart';
import '../../model/etiqueta_m.dart';
import '../../model/hc_receta_medica_m.dart';
import '../../providers/auth_service.dart';

class RecetaMedicaEditorVM {
  // Creating a Field/Property
  late String geekName;
  final HistoriaClinicaVM histClinicaVm;

  ValueNotifier<bool> isEditing = ValueNotifier(false);

  ValueNotifier<bool> isNewRecord = ValueNotifier(false);

  ValueNotifier<HcRecetaMedicaM> selectedRecetaVN =
      ValueNotifier(HcRecetaMedicaM.empty());

  final ValueNotifier<List<HcRecetaMedicaDetM>> recetaDetalleListVN =
      ValueNotifier(List.empty(growable: true));

  List<HcRecetaMedicaDetM> get recetaMedicaDetList => recetaDetalleListVN.value;

  set recetaMedicaDetM(HcRecetaMedicaDetM value) {
    recetaDetalleListVN.value.add(value);
    recetaDetalleListVN.notifyListeners();
  }

  RecetaMedicaEditorVM({required this.histClinicaVm}) {
    loadEtiquetaRecetaList();
  }

  final ValueNotifier<EtiquetaM?> selectedTipoRegistro =
      ValueNotifier<EtiquetaM?>(null);

  static List<EtiquetaM> recetaEtiquetaList =
      List.empty(growable: true); // Option 2
  static bool _isLoadingTipoConsulta = false;

  Future<void> loadEtiquetaRecetaList() async {
    if (recetaEtiquetaList.isNotEmpty || _isLoadingTipoConsulta) {
      return;
    }
    _isLoadingTipoConsulta = true; // Set the flag before starting
    //Busqueda del los servicios.
    try {
      Map<String, dynamic> params = {};
      params["clasificadorDetIdP"] = RecetaMedicaTipoConsultaTks.Id;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                  query findEtiquetaList($clasificadorDetIdP: UUID!) {
                    etiqueta(
                      where: { origenTipoId: { eq: $clasificadorDetIdP }, activo: { eq: true } }
                    ) {
                      id
                      nombre
                      descripcion
                      creadorId
                      creadorDesc
                      creadorFecha
                    }
                  }
                   '''),
            ),
          );
      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        dynamic res = result.data?['etiqueta'];
        //res = res[0] as Map<String, dynamic>;
        if (res == null || res.isEmpty) {
          return;
        }
        List<EtiquetaM> items = EtiquetaM.fromMapJson(res).items;
        recetaEtiquetaList.addAll(items);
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

  HcRecetaMedicaM get selectedRoot => selectedRecetaVN!.value;

  set selectedRoot(HcRecetaMedicaM value) {
    selectedRecetaVN?.value = value;
    if (value == null) {
      recetaDetalleListVN.value = List.empty(growable: false);
    } else {
      recetaDetalleListVN.value = value.detalleList;
      if (value.id == null) {
        editRecord();
        return;
      }
      cancelEditionData();
    }
  }

  void loadSelectedTipoRegistro() {
    for (int i = 0; i < recetaEtiquetaList.length; i++) {
      if (recetaEtiquetaList[i].id == selectedRecetaVN!.value.tipoReceta?.id) {
        selectedTipoRegistro.value = recetaEtiquetaList[i];
        break;
      }
    }
  }

  // Creating the getter method
  // to get input from Field/Property
  String get getName {
    return geekName;
  }

  ValueNotifier<HcRecetaMedicaDetM> selectedDetVN =
      ValueNotifier(HcRecetaMedicaDetM.empty());
  HcRecetaMedicaDetM get selectedDet => selectedDetVN.value;
  ProductoServicioListM productoSelecionado = ProductoServicioListM.empty();
  set productoSelecionadoM(ProductoServicioListM productoSelecionadoM) {
    productoSelecionado = productoSelecionadoM;
  }

  set selectedDet(HcRecetaMedicaDetM selectedDet) {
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
    isEditing.value = true;
    loadSelectedTipoRegistro();
  }

  @override
  void loadMasterList() {
    // TODO: implement loadMasterList
  }
  @override
  CompraVentaServDetM addNewRecord() {
    // TODO: implement addNewRecord
    throw UnimplementedError();
  }

  void addRecetaMedicaDet() {
    //verifie if productoSelecionadoM is not present in recetaDetalleListVN
    if (recetaDetalleListVN.value
        .any((element) => element.productoId == productoSelecionado.id)) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.warnMessage,
          msg: "El producto ya se encuentra en la lista.");
      return;
    }

    recetaDetalleListVN.value.add(selectedDet);
    recetaDetalleListVN.notifyListeners();
  }

  void addNewRecetaMedicaDet(ProductoServicioListM productoSel) {
    //verifie if productoSelecionadoM is not present in recetaDetalleListVN
    if (recetaDetalleListVN.value
        .any((element) => element.productoId == productoSel.id)) {
      histClinicaVm.showMessage(
          msgType: MessageInfo.warnMessage,
          msg: "El producto ya se encuentra en la lista.");
      return;
    }
    HcRecetaMedicaDetM newDet = HcRecetaMedicaDetM();
    newDet.productoId = productoSel.id;
    newDet.productoCodigo = productoSel.codigo;
    newDet.producto = productoSel;
    newDet.productoCodigo = productoSel.codigo;
    newDet.productoTipoDesc = productoSel.nombre;
    newDet.cantidad = 1;
    newDet.medicamentoDesc = productoSel.nombre;
    recetaDetalleListVN.value.add(newDet);
    recetaDetalleListVN.notifyListeners();
  }

  void remoteRecetaMedicaDet(int index) {
    recetaDetalleListVN.value.removeAt(index);
    recetaDetalleListVN.notifyListeners();
  }

  Future<List<ProductoServicioListM>> loadProductoServicioList(
      String paramSearch) async {
    // find the list of recetaMedicaDetList by paramSearch with graphql
    try {
      Map<String, dynamic> params = {};
      params["paramP"] = paramSearch.trim();
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
              fetchPolicy: FetchPolicy.noCache,
              variables: params,
              document: gql(r'''
                 query findProdRecetaMedicaDetList($paramP: String) {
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
