import 'package:consulta_externa/sissub/sina/model/compra_venta_serv_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_persona_paciente_dato_m.dart';
import 'package:consulta_externa/sissub/sina/model/venta_serv_salud_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/venta_serv_salud_m.dart';
import 'package:consulta_externa/sissub/sina/providers/auth_service.dart';
import 'package:consulta_externa/sissub/sina/service/graph_ql_afiliacion_service.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/tokens/almacen_etiqueta_tks.dart';
import 'package:sissub_commons/sissub/common/tokens/gen_tokens.dart';
import 'package:sissub_commons/sissub/common/tokens/producto_servicio_etiqueta_tks.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_view_i.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_vm.dart';
import '../../model/compra_venta_servicio_m.dart';
import '../../model/producto_servicio_m.dart';

class VentaServicioEditorVM<ViewI extends PanelViewI>
    extends PanelVm<VentaServSaludM, PanelViewI> {
  // Creating a Field/Property
  late String geekName;
  late String productoParam;

  final ValueNotifier<List<PerPersonaPacienteNaturalM>> personaNaturalList =
      ValueNotifier(List.empty(growable: true));
  final ValueNotifier<List<ProductoServicioListM>> prodList =
      ValueNotifier(List.empty(growable: true));
  final ValueNotifier<List<VentaServSaludDetM>> notaDetalleList =
      ValueNotifier(List.empty(growable: true));
  final ValueNotifier<List<ProductoServicioListM>> agendasList =
      ValueNotifier(List.empty(growable: true));
  final ValueNotifier<List<ProductoServicioListM>> agendaReservasList =
      ValueNotifier(List.empty(growable: true));
  //BEGIN SERVICES
  GraphQLAfiliacionService afiliacionService = GraphQLAfiliacionService();

  @override
  void initData() {
    super.initData();
    _loadSaleServices();
  }

  void _loadSaleServices() {
    findProductoServicioList("");
  }

  set selectedRoot(VentaServSaludM? value) {}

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

  addNotaDetalle(ProductoServicioListM prodServicio) {
    var notaDetalle = VentaServSaludDetM();
    notaDetalle.productoServicioCodigo = "";
    notaDetalle.productoServicioDesc = prodServicio.nombre;
    notaDetalle.productoServicioCodigo = prodServicio.codigo;
    notaDetalle.cantidad = 1;
    notaDetalleList.value.add(notaDetalle);
  }

  removeNotaDetalle(CompraVentaServDetM notaDetalle) {
    notaDetalleList.value.remove(notaDetalle);
  }

  @override
  saveEditedData() {
    baseView?.savedRecord();
  }

  @override
  saveNewData() async {
    if (selectedRecord?.receptorId == null) {
      baseView?.showMenssage(MessageInfo(
          msgType: MessageInfo.errorMessage,
          msg: "Debes seleccionar un paciente."));
      return;
    }
    for (var element in prodList.value) {
      if (element.activo) {
        VentaServSaludDetM comVentDet =
            VentaServSaludDetM(id: GenTokens.GenericTokens);
        comVentDet.productoServicioId = element.id!;
        comVentDet.cantidad = 1;
        comVentDet.notaEntSalId = GenTokens.GenericTokens;
        selectedRecord?.detalleList.add(comVentDet);
      }
      if (selectedRecord?.receptorId!.isEmpty ?? true) {
        baseView?.showMenssage(MessageInfo(
            msgType: MessageInfo.errorMessage,
            msg: "Debes seleccionar un paciente."));
      }
    }

    String querySave = r'''
      mutation createProdServiceSales($inputConsultaVar: CompraVentaConsultorioMInput!)
      {
          createMedicalAppointment(inputConsultaMut: $inputConsultaVar){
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
              variables: {"inputConsultaVar": selectedRecord?.toJson()},
            ),
          );

      if (result.hasException) {
        baseView?.showMenssage(MessageInfo(
            msgType: MessageInfo.errorMessage, msg: result.toString()));
        //throw Exception(result.exception);
      } else {
        var fromJson = MessageInfo.fromJson(
            result.data?["createMedicalAppointment"] as Map<String, dynamic>);
        if (fromJson.msgType == MessageInfo.errorMessage) {
          baseView?.showMenssage(MessageInfo(
              msgType: MessageInfo.errorMessage, msg: fromJson.msg));
          return;
        }
        baseView?.showMenssage(
            MessageInfo(msgType: fromJson.msgType, msg: fromJson.msg));
        return CompraVentaServicioM.fromJson(
            fromJson.dataResult as Map<String, dynamic>);
      }
    } catch (error) {
      baseView?.showMenssage(MessageInfo(
          msgType: MessageInfo.errorMessage, msg: error.toString()));
      //throw Exception(error);
    }
  }

  findProductoServicioList(String param) async {
    //Busqueda del los servicios.
    try {
      Map<String, dynamic> params = {};
      List<String> etiquetas = [AlmacenEtiquetaTks.consultorios];
      params["etiquetasP"] = etiquetas;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
                fetchPolicy: FetchPolicy.noCache,
                variables: params,
                document: gql(
                  r'''
                  query findProductosByAlmacen($etiquetasP:[UUID]!){
                      entradaSalidaDet(
                        where: {
                          almEntradaSalida: {
                            almacen: { almAlmacenEtiqueta: { any: true, all: { etiquetaId: { in: $etiquetasP } } } }
                          }
                        }
                      ) {
                        productoServicioDesc
                        productoServicioId
                      }
                    }
            ''',
                )),
          );

      prodList.value.clear();
      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List? res = result.data?['productoServ'];
        if (res == null || res.isEmpty) {
          return;
        }
        var datos = ProductoServicioListM.fromMapJson(res).items;
        prodList.value.addAll(datos);
      }
    } catch (error) {
      return prodList.value.clear();
    }
    prodList.notifyListeners();
  }

  findAgendasList() async {
    //Busqueda del los servicios.
    try {
      Map<String, dynamic> params = {};
      List<String> etiquetas = [
        ProductoServicioEtiquetaTks.ventaServicioConsulta
      ];
      params["etiquetasP"] = etiquetas;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
                fetchPolicy: FetchPolicy.noCache,
                variables: params,
                document: gql(
                  r'''
           query findProductoServ ($etiquetasP:[UUID]!){
              productoServ(
                where: { almProductoServicioEtiqueta: { any: true,  all: { etiquetaId: { in: $etiquetasP } } } }
              ) {
                codigo
                contadorUso
                esServicio
                etiquetaId
                hojaProdServicioId
                id
                nombre
                padreId
                padrePath
                pesoOrden
                precioBase
                texto1
                unidadMedidaId
                unidadMedida {
                  nombre
                }
                almProductoServicioEtiqueta {
                  etiquetaId
                }
              }
            }
            ''',
                )),
          );

      agendasList.value.clear();
      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List? res = result.data?['productoServ'];
        if (res == null || res.isEmpty) {
          return;
        }
        var datos = ProductoServicioListM.fromMapJson(res).items;
        prodList.value.addAll(datos);
      }
    } catch (error) {
      return prodList.value.clear();
    }
    prodList.notifyListeners();
  }

  findAgendaReservaList() async {
    //Busqueda del los servicios.
    try {
      Map<String, dynamic> params = {};
      List<String> etiquetas = [
        ProductoServicioEtiquetaTks.ventaServicioConsulta
      ];
      params["etiquetasP"] = etiquetas;
      QueryResult result = await AuthService().clientToQuery()!.query(
            QueryOptions(
                fetchPolicy: FetchPolicy.noCache,
                variables: params,
                document: gql(
                  r'''
           query findProductoServ ($etiquetasP:[UUID]!){
              productoServ(
                where: { almProductoServicioEtiqueta: { any: true,  all: { etiquetaId: { in: $etiquetasP } } } }
              ) {
                codigo
                contadorUso
                esServicio
                etiquetaId
                hojaProdServicioId
                id
                nombre
                padreId
                padrePath
                pesoOrden
                precioBase
                texto1
                unidadMedidaId
                unidadMedida {
                  nombre
                }
                almProductoServicioEtiqueta {
                  etiquetaId
                }
              }
            }
            ''',
                )),
          );

      agendasList.value.clear();
      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List? res = result.data?['productoServ'];
        if (res == null || res.isEmpty) {
          return;
        }
        var datos = ProductoServicioListM.fromMapJson(res).items;
        prodList.value.addAll(datos);
      }
    } catch (error) {
      return prodList.value.clear();
    }
    prodList.notifyListeners();
  }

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
              codigoHc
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
              tipoSangreId
            }
           }
            """),
            ),
          );

      if (result.hasException) {
        throw Exception(result.exception);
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

  @override
  cancelEditionData() {}

  @override
  editRecord() {
    baseView?.editingRecord();
  }

  @override
  VentaServSaludM addNewRecord() {
    var ventaServSaludM = VentaServSaludM();
    ventaServSaludM.id = GenTokens.GenericTokens;
    ventaServSaludM.receptorDesc = GenTokens.GenericTokens;
    ventaServSaludM.observaciones = GenTokens.GenericTokens;
    return ventaServSaludM;
  }

  void productSelected(ProductoServicioListM elementAt) {
    elementAt.activo = true;
    for (var element in prodList.value) {
      if (element.codigo != elementAt.codigo) {
        element.activo = false;
      }
    }
    prodList.notifyListeners();
  }
}
