import 'package:consulta_externa/sissub/sina/consulta_externa/view_model/historia_clinica_vm.dart';
import 'package:consulta_externa/sissub/sina/model/clasificador_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_laboratorio_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_laboratorio_m.dart';
import 'package:flutter/material.dart';
import '../../model/producto_servicio_m.dart';
import '../../token/generic_tks.dart';
import '../../view/common/auto_complete_widget.dart';
import '../view_model/hc_laboratorio_vm.dart';

class LaboratorioEditorV extends StatelessWidget {
  late LaboratorioEditorVM laboratorioVm;
  final HistoriaClinicaVM histClinicaVmP;
  final String titleView = "Orden de Laboratorio";
  LaboratorioEditorV({super.key, required this.histClinicaVmP}) {
    laboratorioVm = LaboratorioEditorVM(histClinicaVm: histClinicaVmP);
  }

  @override
  Widget build(BuildContext context) {
    //Obtenemos el widget del editor de la consulta.

    return ValueListenableBuilder<bool>(
      valueListenable: laboratorioVm.isEditing,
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
                        tooltip: 'Laboratorio +',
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
                        tooltip: 'Editar Laboratorio +',
                        onPressed: () {
                          laboratorioVm.editRecord();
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
                          ValueListenableBuilder<HcLaboratorioM>(
                            valueListenable:
                                laboratorioVm.selectedLaboratorioVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Tipo Receta: ${value.tipoLaboratorio?.nombre ?? ""}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable:
                                laboratorioVm.selectedLaboratorioVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Fecha: ${value.observaciones ?? ""}");
                            },
                          )
                        ]),
                      ],
                    ),
                    ValueListenableBuilder<List<HcLaboratorioDetM>>(
                      valueListenable: laboratorioVm.laboratorioDetalleListVN,
                      builder: (context, value, child) {
                        List<Widget> lWidget = List.empty(growable: true);

                        Column cn = Column(
                          children: lWidget,
                        );

                        for (int indexDisg = 0;
                            indexDisg < value.length;
                            indexDisg++) {
                          HcLaboratorioDetM laboDetalle =
                              value.elementAt(indexDisg);
                          // if (diagMed.activo == false) {
                          //   continue;
                          // }
                          // Widget para agregar nuevo Diagnostico CIE
                          // consultaMedDatosVm.diagnosticoCieList
                          Text cieText = Text(
                              "Producto: ${"${laboDetalle.producto?.codigo ?? ""} / ${laboDetalle.producto?.nombre ?? ""}"}");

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
        laboratorioVm.selectedLaboratorioVN.value.observaciones ?? "";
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
                          laboratorioVm.selectedLaboratorioVN.value
                              .observaciones = laboratorioVm
                                  .selectedLaboratorioVN.value.observaciones ??
                              _observacionesCtrl.text;
                          laboratorioVm.saveNewData();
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
                              laboratorioVm.cancelEditionData();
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
                                    child: ValueListenableBuilder<
                                        ClasificadorDetM?>(
                                      // Add the type here
                                      valueListenable:
                                          laboratorioVm.selectedTipoRegistro,
                                      builder: (context, value, child) {
                                        return DropdownButton<ClasificadorDetM>(
                                          hint: const Text('Elige el tipo'),
                                          value:
                                              value, // Use the value directly
                                          onChanged: (newValue) {
                                            laboratorioVm.selectedTipoRegistro
                                                .value = newValue;
                                          },
                                          items: LaboratorioEditorVM
                                              .tipoConsultaList
                                              .map((location) {
                                            return DropdownMenuItem<
                                                ClasificadorDetM>(
                                              // Add the type here
                                              value: location,
                                              child: Text(ClasificadorDetM
                                                  .toStaticString(location)),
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
                                  laboratorioVm.addNewLaboratorioDet(
                                      laboratorioVm.productoSelecionado);
                                },
                              ),
                            ],
                          ),
                          ValueListenableBuilder<List<HcLaboratorioDetM>>(
                            valueListenable:
                                laboratorioVm.laboratorioDetalleListVN,
                            builder: (context, value, child) {
                              List<Widget> lWidget = List.empty(growable: true);

                              Column cn = Column(
                                children: lWidget,
                              );

                              for (int indexDisg = 0;
                                  indexDisg < value.length;
                                  indexDisg++) {
                                HcLaboratorioDetM recetaMedDetM =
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
                                    laboratorioVm
                                        .removeLaboratorioDet(indexDisg);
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
          return laboratorioVm.loadProductoServicioList(patientTxtSearch);
        },
        displayStringForOption: (persona) =>
            "${persona.nombre} ${persona.codigo} ${persona.nombre}",
        selectedOption: (selection) {
          //viewModel.evolClinicaDatos = (selection.toJson());
          laboratorioVm.productoSelecionado = selection;
          laboratorioVm.addNewLaboratorioDet(selection);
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
