import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_list_m.dart';
import 'package:sissub_commons/sissub/common/shared/events/base_abm_evt.dart';
import 'package:sissub_commons/sissub/common/shared/events/event_bus.dart';
import 'package:sissub_commons/sissub/common/view/panel_v.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_view_i.dart';
import 'package:flutter/material.dart';
import '../view_model/hc_venta_servicios_editor_vm.dart';
import '../../common/shared/consulta_editor_evt.dart';

class VentaServiciosEditorV extends StatefulWidget {
  final HcEvolClinicaListM? consultaM;
  final ShapeBorder? shape;
  const VentaServiciosEditorV({super.key, this.consultaM, this.shape});
  @override
  State<VentaServiciosEditorV> createState() => _VentaServiciosEditorVState();
}

class _VentaServiciosEditorVState extends PanelV<
    VentaServiciosEditorVM<_VentaServiciosEditorVState>,
    VentaServiciosEditorV> implements PanelViewI {
  _VentaServiciosEditorVState()
      : super(
            viewModel: VentaServiciosEditorVM(),
            title: "Registro de servicio") {
    viewModel.baseView = this;
  }

  @override
  Widget build(BuildContext context) {
    viewModel.selectedRecord = widget.consultaM;
    if (viewModel.selectedRecord?.isEditing ?? false) {
      return getEditor(context, viewModel.selectedRecord);
    } else {
      return getRedeableEditor(context, viewModel.selectedRecord);
    }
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
          viewModel.selectedRecord?.isEditing = false;
        });
      }
    });
  }

  Widget getRedeableEditor(
      BuildContext context, HcEvolClinicaListM? consultaM) {
    return Container(
        margin: const EdgeInsets.all(15.0),
        padding: const EdgeInsets.all(3.0),
        decoration: BoxDecoration(
            //border: Border.all(width: 2, color: Colors.lightBlue),
            borderRadius: const BorderRadius.all(Radius.circular(15)),
            boxShadow: <BoxShadow>[
              BoxShadow(
                offset: const Offset(0, 1),
                blurRadius: 5,
                color: Colors.lightBlue.withOpacity(0.1),
              ),
            ]),
        child: Column(children: [
          SafeArea(
            top: false,
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(children: [
                Row(
                  children: [
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              alignment: Alignment.centerLeft,
                              child: const SectionTitle(title: "Receta Médica"))
                        ]),
                    const Spacer(
                      flex: 2, // <-- SEE HERE
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.add_card),
                          tooltip: 'Nueva Receta',
                          onPressed: () {},
                        ),
                      ],
                    ),
                    Container(
                        margin: const EdgeInsets.only(right: 15.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            IconButton(
                              icon: const Icon(Icons.edit_attributes),
                              tooltip: 'Editar receta',
                              onPressed: () {
                                viewModel.editRecord();
                              },
                            ),
                          ],
                        ))
                  ],
                ),
                Card(
                    // This ensures that the Card's children (including the ink splash) are clipped correctly.
                    clipBehavior: Clip.antiAlias,
                    shape: widget.shape,
                    child: Table(
                      columnWidths: const {
                        0: FlexColumnWidth(1),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(1),
                        3: FlexColumnWidth(2),
                        4: FlexColumnWidth(1),
                        5: FlexColumnWidth(2),
                      },
                      children: const [
                        TableRow(children: [
                          Text("Tipo de receta:"),
                          Text(""), //consultaM?.tipoConsultaDesc ??
                          Text("Examen físico:"),
                          Text("Este es el Motivo de Cosulta:"),
                        ]),
                        TableRow(children: [
                          Text("Diágnostico: "),
                          Text("Este es el Diágnostico: "),
                          Text("Tratamiento:"),
                          Text("Este es el Tratamiento: "),
                        ]),
                        TableRow(children: [
                          Text("Diagnóstico CIE A: "),
                          Text("Selección de Diagnóstico CIE A: "),
                          Text("Diagnóstico CIE B:"),
                          Text("Selección de Diagnóstico CIE B:")
                        ]),
                        TableRow(children: [
                          Text("Diagnóstico CIE C: "),
                          Text("Selección de Diagnóstico CIE C: "),
                          Text("Diagnóstico CIE D:"),
                          Text("Selección de Diagnóstico CIE D:"),
                        ]),
                        TableRow(children: [
                          Text("Diagnóstico CIE E: "),
                          Text("Selección de Diagnóstico CIE E: "),
                          Text("Diagnóstico CIE F:"),
                          Text("Selección de Diagnóstico CIE F:"),
                        ]),
                        TableRow(children: [
                          Text("Recomendaciones: "),
                          Text("Selección de Recomendaciones: "),
                          Text("Observaciones:"),
                          Text("Selección de Observaciones:"),
                        ]),
                      ],
                    )),
              ]),
            ),
          )
        ]));
  }

  Widget getEditor(BuildContext context, HcEvolClinicaListM? consultaM) {
    return Container(
        margin: const EdgeInsets.all(15.0),
        padding: const EdgeInsets.all(3.0),
        decoration: BoxDecoration(
          border: Border.all(width: 3, color: Colors.blue),
          borderRadius: const BorderRadius.all(Radius.circular(15)),
        ),
        child: Column(
          children: [
            SafeArea(
              top: false,
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                  alignment: Alignment.centerLeft,
                                  child: const SectionTitle(
                                      title: "Receta Médica"))
                            ]),
                        const Spacer(
                          flex: 2, // <-- SEE HERE
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            IconButton(
                              icon: const Icon(Icons.save),
                              tooltip: 'Guardar',
                              onPressed: () {
                                viewModel.saveNewData();
                              },
                            ),
                          ],
                        ),
                        Container(
                            margin: const EdgeInsets.only(right: 15.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                IconButton(
                                  icon: const Icon(Icons.cancel),
                                  tooltip: 'Cancelar',
                                  onPressed: () {
                                    viewModel.cancelEditionData();
                                  },
                                ),
                              ],
                            ))
                      ],
                    ),
                    SizedBox(
                      child: Card(
                          // This ensures that the Card's children (including the ink splash) are clipped correctly.
                          clipBehavior: Clip.antiAlias,
                          shape: widget.shape,
                          child: Table(
                            children: [
                              TableRow(children: [
                                const Text("Tipo: "),
                                DropdownButton(
                                    hint: Text(
                                      'Select Item',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: <String>[
                                      'Liname',
                                      'Hospitalaria',
                                      'Psicotrópico'
                                    ].map<DropdownMenuItem<String>>(
                                        (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                    onChanged: (Object? value) {}),
                                const Text("Fecha:"),
                              ]),
                              const TableRow(children: [
                                Text("Recomendaciones: "),
                                TextField(),
                                Text("Observaciones:"),
                                TextField(),
                              ]),
                            ],
                          )),
                    ),
                  ],
                ),
              ),
            )
          ],
        ));
  }

  @override
  void savedRecord() {
    setState(() {
      viewModel.selectedRecord?.isEditing = false;
    });
  }

  @override
  void editingRecord() {
    setState(() {
      viewModel.selectedRecord?.isEditing = true;
    });
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    Key? key,
    required this.title,
  }) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }
}
