import 'package:sissub_commons/sissub/common/shared/events/base_abm_evt.dart';
import 'package:sissub_commons/sissub/common/shared/events/event_bus.dart';
import 'package:sissub_commons/sissub/common/utils/date_format_converter.dart';
import 'package:sissub_commons/sissub/common/view/components/profile_info.dart';
import 'package:sissub_commons/sissub/common/view/components/search_view.dart';
import 'package:sissub_commons/sissub/common/view/panel_v.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_list_view_i.dart';
import 'package:flutter/material.dart';
import '../../common/shared/consulta_editor_evt.dart';
import '../../model/compra_venta_servicio_m.dart';
import '../view_model/lista_venta_servicio_editor_vm.dart';

class ListaVentaServicioEditorV extends StatefulWidget {
  final CompraVentaServicioM? laboratorioM;
  final ShapeBorder? shape;
  const ListaVentaServicioEditorV({super.key, this.laboratorioM, this.shape});
  @override
  State<ListaVentaServicioEditorV> createState() =>
      _ListaVentaServicioEditorVState();
}

class _ListaVentaServicioEditorVState extends PanelV<
    ListaVentaServicioEditorVM<_ListaVentaServicioEditorVState>,
    ListaVentaServicioEditorV> implements PanelListViewI {
  _ListaVentaServicioEditorVState()
      : super(
            viewModel: ListaVentaServicioEditorVM(),
            title: "Lista de venta servicio") {
    viewModel.baseView = this;
  }

  @override
  Widget build(BuildContext context) {
    viewModel.selectedRoot = widget.laboratorioM;
    return Row(
      children: [
        Expanded(
            flex: 5,
            child: Column(
              children: [
                ProfileInfo(
                  child: Row(
                    children: [
                      Expanded(
                        child: SearchView(
                          onChangeValue: (text) async {
                            viewModel.buscarVentaServicio(text);
                          },
                          hintText: "Buscar afilidos/servicio",
                        ),
                      ),
                      TextButton.icon(
                          label: const Text("Nuevo"),
                          icon: const Icon(Icons.add),
                          onPressed: () {})
                    ],
                  ),
                ),
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: ValueNotifier(viewModel.masterList),
                    builder: (context, afiliacion, child) {
                      if (afiliacion.isEmpty) {
                        return const Center(
                          child: Text("No hay datos para mostrar"),
                        );
                      } else {
                        return getTable(context);
                      }
                    },
                  ),
                )
              ],
            ))
      ],
    );
  }

  Widget getTable(BuildContext context) {
    List<TableRow> listaTableRows = List.empty(growable: true);

    listaTableRows.add(TableRow(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
        ),
        children: [
          SizedBox(
            height: 40,
            child: Row(
              children: [
                SizedBox(
                  width: 200,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'MATRICULA',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'NOMBRES Y APELLIDOS',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'F. VIGENCIA',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'F. FIN ATENCION',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'F. FIN CESANTIA',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'VIGENCIA',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                )
              ],
            ),
          )
        ]));
    for (int i = 0; i < viewModel.masterList.length; i++) {
      var notaEntSalDet = viewModel.masterList[i];
      //print("imprimiendo ${i % 2}");
      TableRow row = TableRow(
          decoration: BoxDecoration(
            color: i % 2 == 0 ? Colors.grey.shade300 : Colors.white,
            boxShadow: [
              notaEntSalDet.isItemSelected
                  ? BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5.0,
                      blurRadius: 7.0,
                      offset: const Offset(0.0, 4.0),
                    )
                  : const BoxShadow(
                      color: Colors.white,
                      spreadRadius: 0.0,
                      blurRadius: .0,
                      offset: Offset.zero,
                    ),
            ],
          ),
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (event) {},
              onHover: (event) {
                setState(() {
                  notaEntSalDet.isItemSelected = true;
                });
              },
              onExit: (event) {
                setState(() {
                  notaEntSalDet.isItemSelected = false;
                });
              },
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        border:
                            Border.all(width: 1, color: Colors.blue.shade50)),
                    height: 40,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 200,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "${notaEntSalDet.notaEntSal?.receptorDesc}",
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "${notaEntSalDet.notaEntSal?.receptorDesc}",
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 150,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                                DateFormaConverter.formatDateToStringDDMMYYYY(
                                    notaEntSalDet.notaEntSal?.fechaDoc)),
                          ),
                        ),
                        SizedBox(
                          width: 150,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              DateFormaConverter.formatDateToStringDDMMYYYY(
                                  notaEntSalDet.notaEntSal?.fechaDoc),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 150,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              DateFormaConverter.formatDateToStringDDMMYYYY(
                                  notaEntSalDet.notaEntSal?.fechaDoc),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 20,
                    child: Visibility(
                      visible: notaEntSalDet.isItemSelected,
                      child: IconButton(
                        hoverColor: Theme.of(context).colorScheme.primary,
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          // context.pushRoute(AfiliacionFormRoute(
                          //     afiliacionId: "${notaEntSalDet.id}"));
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          ]);
      listaTableRows.add(row);
    }

    // for (var producto in listaAfiliados) {

    // }

    // Table table = Table(
    //   //border: TableBorder.all(width: 1),
    //   defaultVerticalAlignment: TableCellVerticalAlignment.middle,
    //   columnWidths: const {
    //     0: FixedColumnWidth(200),
    //     1: FlexColumnWidth(1),
    //     2: FixedColumnWidth(100),
    //   },
    //   children: listaTableRows,
    // );

    Table table = Table(
      //border: TableBorder.all(width: 1),
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      columnWidths: const {
        0: FlexColumnWidth(1),
      },
      children: listaTableRows,
    );
    return table;
  }

  @override
  void initState() {
    //addServiceCard(); //Initialize with 1 item
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // do what you want here
      registerEventBussListener();
    });
  }

  void registerEventBussListener() {
    eventBus.on<ConsultaEditorEvt>().listen((event) {
      int eventTypeId = event.typeEvt;
      if (BaseAbmEvt.SavedRecord == eventTypeId) {
        setState(() {
          viewModel.isEditing = false;
        });
      }
    });
  }

  @override
  void savedRecord() {
    setState(() {
      viewModel.isEditing = false;
    });
  }

  @override
  void editingRecord() {
    setState(() {
      viewModel.isEditing = true;
    });
  }
}
