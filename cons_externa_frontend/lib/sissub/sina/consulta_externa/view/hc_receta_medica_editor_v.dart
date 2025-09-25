import 'package:consulta_externa/sissub/sina/consulta_externa/view_model/historia_clinica_vm.dart';
import 'package:consulta_externa/sissub/sina/model/etiqueta_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_receta_medica_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/producto_servicio_m.dart';
import 'package:flutter/material.dart';
import '../../model/clasificador_det_m.dart';
import '../../model/hc_receta_medica_m.dart';
import '../../token/generic_tks.dart';
import '../../view/common/auto_complete_widget.dart';
import '../view_model/hc_receta_medica_editor_vm.dart';

class RecetaMedicaEditorV extends StatelessWidget {
  late RecetaMedicaEditorVM recetaMedicaVm;
  final HistoriaClinicaVM histClinicaVmP;

  final String titleView = "Receta médica";
  RecetaMedicaEditorV({super.key, required this.histClinicaVmP}) {
    recetaMedicaVm = RecetaMedicaEditorVM(histClinicaVm: histClinicaVmP);
  }

  @override
  Widget build(BuildContext context) {
    //Obtenemos el widget del editor de la consulta.

    return ValueListenableBuilder<bool>(
      valueListenable: recetaMedicaVm.isEditing,
      builder: (context, value, child) {
        if (value) {
          return getEditor(child);
        }
        return getRedeableEditor(child);
      },
    );
  }

  Widget getRedeableEditor(Widget? child) {
    return SafeArea(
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
                        child: SectionTitle(title: titleView))
                  ]),
              const Spacer(
                flex: 2, // <-- SEE HERE
              ),
              Container(
                  margin: const EdgeInsets.only(right: 15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(Icons.addchart),
                        tooltip: 'Receta +',
                        onPressed: () {
                          //recetaMedicaVm.addNewReceta();
                        },
                      ),
                    ],
                  )),
              Container(
                  margin: const EdgeInsets.only(right: 15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(Icons.edit_document),
                        tooltip: 'Editar Receta +',
                        onPressed: () {
                          recetaMedicaVm.editRecord();
                        },
                      ),
                    ],
                  )),
            ],
          ),
          Card(
              // This ensures that the Card's children (including the ink splash) are clipped correctly.
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(1),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(1),
                        3: FlexColumnWidth(2),
                        4: FlexColumnWidth(1),
                        5: FlexColumnWidth(2),
                        6: FlexColumnWidth(1),
                        7: FlexColumnWidth(2),
                      },
                      children: [
                        TableRow(children: [
                          ValueListenableBuilder<HcRecetaMedicaM>(
                            valueListenable: recetaMedicaVm.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Tipo Receta: ${value.tipoReceta?.nombre ?? ""}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: recetaMedicaVm.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Fecha: ${value.observaciones ?? ""}");
                            },
                          )
                        ]),
                      ],
                    ),
                    ValueListenableBuilder<List<HcRecetaMedicaDetM>>(
                      valueListenable: recetaMedicaVm.recetaDetalleListVN,
                      builder: (context, value, child) {
                        List<Widget> lWidget = List.empty(growable: true);

                        Column cn = Column(
                          children: lWidget,
                        );

                        for (int indexDisg = 0;
                            indexDisg < value.length;
                            indexDisg++) {
                          HcRecetaMedicaDetM diagMed =
                              value.elementAt(indexDisg);
                          // if (diagMed.activo == false) {
                          //   continue;
                          // }
                          // Widget para agregar nuevo Diagnostico CIE
                          // consultaMedDatosVm.diagnosticoCieList
                          Text cieText = Text(
                              "Producto: ${"${diagMed.productoCodigo ?? ""} / ${diagMed.medicamentoDesc ?? ""}"}");

                          Row row = Row(
                            children: [
                              Expanded(
                                  child: Padding(
                                padding: EdgeInsets.all(
                                    GenericTks.paddingEditorTable),
                                child: cieText,
                              )),
                            ],
                          );
                          lWidget.add(row);
                        }
                        return Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: Colors.black38)),
                            child: cn);
                      },
                    ),
                  ],
                ),
              )),
        ]),
      ),
    );
  }

  Widget getEditor(Widget? consMedWg) {
    TextEditingController _observacionesCtrl = TextEditingController();
    _observacionesCtrl.text =
        recetaMedicaVm.selectedRecetaVN.value.observaciones ?? "";
    return SafeArea(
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
                            child: SectionTitle(title: titleView))
                      ]),
                  const Spacer(
                    flex: 2, // <-- SEE HERE
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(Icons.save),
                        tooltip: 'Guardar receta',
                        onPressed: () {
                          recetaMedicaVm.selectedRecetaVN.value.observaciones =
                              recetaMedicaVm
                                      .selectedRecetaVN.value.observaciones ??
                                  _observacionesCtrl.text;
                          recetaMedicaVm.saveNewData();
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
                              recetaMedicaVm.cancelEditionData();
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
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Table(
                            //border: TableBorder.all(color: Colors.grey, width: 1.0),
                            children: [
                              TableRow(children: [
                                Padding(
                                    padding: EdgeInsets.all(
                                        GenericTks.paddingEditorTable),
                                    child: ValueListenableBuilder<EtiquetaM?>(
                                      // Add the type here
                                      valueListenable:
                                          recetaMedicaVm.selectedTipoRegistro,
                                      builder: (context, value, child) {
                                        return DropdownButton<EtiquetaM>(
                                          hint: const Text('Elige el tipo'),
                                          value:
                                              value, // Use the value directly
                                          onChanged: (newValue) {
                                            recetaMedicaVm.selectedTipoRegistro
                                                .value = newValue;
                                          },
                                          items: RecetaMedicaEditorVM
                                              .recetaEtiquetaList
                                              .map((location) {
                                            return DropdownMenuItem<EtiquetaM>(
                                              // Add the type here
                                              value: location,
                                              child: Text(
                                                  EtiquetaM.toStaticString(
                                                      location)),
                                            );
                                          }).toList(),
                                        );
                                      },
                                    )),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _observacionesCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText: "Escribe alguna observación.",
                                        labelText: 'Observaciones'),
                                  ),
                                ),
                              ]),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: getAutoCompleteProducto(),
                              ),
                              TextButton.icon(
                                icon: const Icon(Icons.add),
                                label: const Text('Producto/Servicio'),
                                onPressed: () {
                                  recetaMedicaVm.addNewRecetaMedicaDet(
                                      recetaMedicaVm.productoSelecionado);
                                },
                              ),
                            ],
                          ),
                          ValueListenableBuilder<List<HcRecetaMedicaDetM>>(
                            valueListenable: recetaMedicaVm.recetaDetalleListVN,
                            builder: (context, value, child) {
                              List<Widget> lWidget = List.empty(growable: true);

                              Column cn = Column(
                                children: lWidget,
                              );

                              for (int indexDisg = 0;
                                  indexDisg < value.length;
                                  indexDisg++) {
                                HcRecetaMedicaDetM recetaMedDetM =
                                    value.elementAt(indexDisg);

                                // if (diagMed.activo == false) {
                                //   continue;
                                // }
                                // Widget para agregar nuevo Diagnostico CIE
                                // consultaMedDatosVm.diagnosticoCieList
                                Text cieText = Text(
                                    "Producto/servicio: ${"${recetaMedDetM.medicamentoDesc ?? ""} ${recetaMedDetM.cantidad ?? ""}"}");
                                // Boton para remover el objeto.
                                IconButton iButton = IconButton(
                                  icon:
                                      const Icon(Icons.delete_outline_rounded),
                                  tooltip: 'Borrar',
                                  onPressed: () {
                                    recetaMedicaVm
                                        .remoteRecetaMedicaDet(indexDisg);
                                  },
                                );
                                Row row = Row(
                                  children: [
                                    Expanded(
                                        child: Padding(
                                      padding: EdgeInsets.all(
                                          GenericTks.paddingEditorTable),
                                      child: cieText,
                                    )),
                                    iButton
                                  ],
                                );
                                lWidget.add(row);
                              }
                              return Container(
                                  decoration: BoxDecoration(
                                      border:
                                          Border.all(color: Colors.black38)),
                                  child: cn);
                            },
                          ),
                        ],
                      ),
                    )),
              ),
            ],
          ),
        ));
  }

  getAutoCompleteProducto() {
    return AutocompleteWidget<ProductoServicioListM>(
        searchFunction: (patientTxtSearch) async {
          // Lógica para buscar personas basado en 'query'
          return recetaMedicaVm.loadProductoServicioList(patientTxtSearch);
        },
        displayStringForOption: (persona) =>
            "${persona.nombre} ${persona.codigo} ${persona.nombre}",
        selectedOption: (selection) {
          //viewModel.evolClinicaDatos = (selection.toJson());
          recetaMedicaVm.productoSelecionado = selection;
          recetaMedicaVm.addNewRecetaMedicaDet(selection);
        },
        hintText: "Selecciona tu producto/Servicio.");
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
        child: Text(title,
            style: Theme.of(context)
                .textTheme
                .titleMedium), // Slightly larger title
      ),
    );
  }
}
