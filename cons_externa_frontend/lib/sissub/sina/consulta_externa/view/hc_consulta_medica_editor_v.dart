import 'package:consulta_externa/sissub/sina/consulta_externa/view/hc_laboratorio_editor_v.dart';
import 'package:consulta_externa/sissub/sina/model/clasificador_det_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_list_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_laboratorio_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_receta_medica_m.dart';
import 'package:consulta_externa/sissub/sina/model/med_diagnostico_cie_m.dart';
import 'package:consulta_externa/sissub/sina/model/med_evolucion_clinica_diag_cie_m.dart';
import 'package:consulta_externa/sissub/sina/model/persona_medico_dato_m.dart';
import 'package:consulta_externa/sissub/sina/token/generic_tks.dart';
import 'package:consulta_externa/sissub/sina/view/common/auto_complete_widget.dart';
import 'package:flutter/material.dart';
import 'package:sissub_commons/sissub/common/view/components/date_input_textform_field.dart';
import 'package:sissub_commons/sissub/common/view/components/datepicker_textfield.dart';
import '../../model/hc_consulta_externa_m.dart';
import '../view_model/historia_clinica_vm.dart';
import 'hc_receta_medica_editor_v.dart';
import '../view_model/hc_consulta_medica_editor_vm.dart';

class HcConsultaMedicaEditorV extends StatelessWidget {
  late HcConsultaMedicaEditorVM consultaMedDatosVm;
  final HistoriaClinicaVM histClinicaVmP;
  HcConsultaMedicaEditorV({super.key, required this.histClinicaVmP}) {
    consultaMedDatosVm =
        HcConsultaMedicaEditorVM(histClinicaVm: histClinicaVmP);
  }

  @override
  Widget build(BuildContext context) {
    //Obtenemos el widget del editor de la consulta.

    return ValueListenableBuilder<bool>(
      valueListenable: consultaMedDatosVm.isEditing,
      builder: (context, value, child) {
        if (value) {
          return getEditor(child);
        }
        return getRedeableEditor(child);
      },
    );
  }

  List<Widget> recetaListWg = List<Widget>.empty(growable: true);

  List<Widget> getRecetaWidget(HcConsultaExternaM? consultaMedM) {
    recetaListWg.clear();
    //Creamos la lista de componentes
    var lengthVar = consultaMedM?.recetasList?.length ?? 0;

    for (int i = 0; i < lengthVar; i++) {
      var element = consultaMedM?.recetasList?[i];
      var recetaMedicaEditorV =
          RecetaMedicaEditorV(histClinicaVmP: histClinicaVmP);
      recetaMedicaEditorV.recetaMedicaVm.selectedRoot = element!;
      recetaListWg.add(recetaMedicaEditorV);
    }
    return recetaListWg;
  }

  List<Widget> laboListWg = List<Widget>.empty(growable: true);
  //Se van a cargar al momento de cargar la consulta médica.
  List<Widget> getLaboaWidget(HcEvolClinicaListM? consultaMedM) {
    laboListWg.clear();
    //Creamos la lista de componentes

    return laboListWg;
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
                        child: const SectionTitle(title: "Consulta Médica"))
                  ]),
              const Spacer(
                flex: 2, // <-- SEE HERE
              ),
              IconButton(
                icon: const Icon(Icons.monitor_heart),
                tooltip: 'Signos vitales',
                onPressed: () {
                  consultaMedDatosVm.addSignosVitales();
                },
              ),
              const Divider(
                color: Colors.grey,
              ),
              IconButton(
                icon: const Icon(Icons.add_card_rounded),
                tooltip: 'Nueva consulta',
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.edit_document),
                tooltip: 'Editar consulta',
                onPressed: () {
                  consultaMedDatosVm.editRecord();
                },
              ),
              const Divider(
                color: Colors.grey,
              ),
              IconButton(
                icon: const Icon(Icons.receipt),
                tooltip: 'Receta +',
                onPressed: () {
                  consultaMedDatosVm.addNewReceta();
                },
              ),
              IconButton(
                icon: const Icon(Icons.science),
                tooltip: 'Laboratorio +',
                onPressed: () {
                  consultaMedDatosVm.addLaboratory();
                },
              ),
              IconButton(
                icon: const Icon(Icons.assignment),
                tooltip: 'Orden Servicios +',
                onPressed: () {
                  consultaMedDatosVm.editRecord();
                },
              ),
              IconButton(
                icon: const Icon(Icons.invert_colors),
                tooltip: 'Orden Servicios +',
                onPressed: () {
                  consultaMedDatosVm.editRecord();
                },
              )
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
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Tipo Consulta: ${value.tipoRegistroDesc}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Fecha: ${value.datosEvolucion.examenFisico}");
                            },
                          )
                        ]),
                        TableRow(children: [
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Motivo de Consulta: ${value.datosEvolucion.motivoConsulta}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Examen físico: ${value.datosEvolucion.examenFisico}");
                            },
                          )
                        ]),
                        TableRow(children: [
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Diágnostico: ${value.datosEvolucion.diagnosticoExt}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Tratamiento: ${value.datosEvolucion.diagnosticoExt}");
                            },
                          ),
                        ]),
                        TableRow(children: [
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Recomendaciones: ${value.datosEvolucion.recomendaciones}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Observaciones: ${value.datosEvolucion.observaciones}");
                            },
                          ),
                        ]),
                        TableRow(children: [
                          ValueListenableBuilder(
                            valueListenable: consultaMedDatosVm.consultaDatosVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Medico Externo: ${value.personaMedico?.descripcion ?? ""} ");
                            },
                          ),
                          const Text(""),
                        ]),
                      ],
                    ),
                    ValueListenableBuilder<List<MedEvolucionClinicaDiagCieM>>(
                      valueListenable:
                          consultaMedDatosVm.evolClinicaDiagnosticoCieList,
                      builder: (context, value, child) {
                        List<Widget> lWidget = List.empty(growable: true);

                        Column cn = Column(
                          children: lWidget,
                        );

                        for (int indexDisg = 0;
                            indexDisg < value.length;
                            indexDisg++) {
                          MedEvolucionClinicaDiagCieM diagMed =
                              value.elementAt(indexDisg);
                          // Widget para agregar nuevo Diagnostico CIE
                          // consultaMedDatosVm.diagnosticoCieList
                          Text cieText = Text(
                              "Diagnóstico CIEx: ${"${diagMed.id ?? ""} ${diagMed.medDiagnosticoCieDesc ?? ""}"}");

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
                    ValueListenableBuilder<List<HcRecetaMedicaM>>(
                      valueListenable: consultaMedDatosVm.recetaList,
                      builder: (context, value, child) {
                        List<Widget> lWidget = List.empty(growable: true);
                        Column cn = Column(
                          children: lWidget,
                        );
                        for (int indexDisg = 0;
                            indexDisg < value.length;
                            indexDisg++) {
                          HcRecetaMedicaM labMed = value.elementAt(indexDisg);
                          // Widget para agregar nuevo Diagnostico CIE

                          RecetaMedicaEditorV recetaMedEditorV =
                              RecetaMedicaEditorV(
                            histClinicaVmP: histClinicaVmP,
                          );
                          recetaMedEditorV.recetaMedicaVm.selectedRoot = labMed;
                          Row row = Row(
                            children: [
                              Expanded(
                                  child: Padding(
                                padding: EdgeInsets.all(
                                    GenericTks.paddingEditorTable),
                                child: recetaMedEditorV,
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
                    ValueListenableBuilder<List<HcLaboratorioM>>(
                      valueListenable: consultaMedDatosVm.laboratorioList,
                      builder: (context, value, child) {
                        List<Widget> lWidget = List.empty(growable: true);
                        Column cn = Column(
                          children: lWidget,
                        );
                        for (int indexDisg = 0;
                            indexDisg < value.length;
                            indexDisg++) {
                          HcLaboratorioM labMed = value.elementAt(indexDisg);
                          // Widget para agregar nuevo Diagnostico CIE
                          // consultaMedDatosVm.diagnosticoCieList
                          LaboratorioEditorV laboEditorV = LaboratorioEditorV(
                              histClinicaVmP: histClinicaVmP);
                          laboEditorV.laboratorioVm.selectedRoot = labMed;
                          Row row = Row(
                            children: [
                              Expanded(
                                  child: Padding(
                                padding: EdgeInsets.all(
                                    GenericTks.paddingEditorTable),
                                child: laboEditorV,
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
    TextEditingController _fechaConslCtrl = TextEditingController();
    TextEditingController _motivoConslCtrl = TextEditingController();
    _motivoConslCtrl.text =
        consultaMedDatosVm.consultaDatos.datosEvolucion.motivoConsulta;
    TextEditingController _examenFisicoCtrl = TextEditingController();
    _examenFisicoCtrl.text =
        consultaMedDatosVm.consultaDatos.datosEvolucion.examenFisico;
    TextEditingController _diagnosticoCtrl = TextEditingController();
    _diagnosticoCtrl.text =
        consultaMedDatosVm.consultaDatos.datosEvolucion.diagnosticoExt;
    TextEditingController _tratameintoCtrl = TextEditingController();
    _tratameintoCtrl.text =
        consultaMedDatosVm.consultaDatos.datosEvolucion.tratamiento;
    TextEditingController _recomendacionesCtrl = TextEditingController();
    _recomendacionesCtrl.text =
        consultaMedDatosVm.consultaDatos.datosEvolucion.recomendaciones;
    TextEditingController _observacionesCtrl = TextEditingController();
    _observacionesCtrl.text =
        consultaMedDatosVm.consultaDatos.datosEvolucion.observaciones;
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
                            child: const SectionTitle(title: "Consulta Médica"))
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
                          consultaMedDatosVm.consultaDatos.datosEvolucion
                              .motivoConsulta = _motivoConslCtrl.text;
                          consultaMedDatosVm.consultaDatos.datosEvolucion
                              .examenFisico = _examenFisicoCtrl.text;
                          consultaMedDatosVm.consultaDatos.datosEvolucion
                              .diagnosticoExt = _diagnosticoCtrl.text;
                          consultaMedDatosVm.consultaDatos.datosEvolucion
                              .tratamiento = _tratameintoCtrl.text;
                          consultaMedDatosVm.consultaDatos.datosEvolucion
                              .recomendaciones = _recomendacionesCtrl.text;
                          consultaMedDatosVm.consultaDatos.datosEvolucion
                              .observaciones = _observacionesCtrl.text;
                          consultaMedDatosVm.consultaDatos.personaMedico =
                              persMedicoSelected;
                          consultaMedDatosVm.consultaDatos.tipoRegistroId =
                              consultaMedDatosVm.selectedTipoRegistro.value?.id;
                          consultaMedDatosVm.saveNewData();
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
                              consultaMedDatosVm.cancelEditionData();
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
                                      valueListenable: consultaMedDatosVm
                                          .selectedTipoRegistro,
                                      builder: (context, value, child) {
                                        return DropdownButton<ClasificadorDetM>(
                                          hint: const Text('Elige el tipo'),
                                          value:
                                              value, // Use the value directly
                                          onChanged: (newValue) {
                                            consultaMedDatosVm
                                                .selectedTipoRegistro
                                                .value = newValue;
                                          },
                                          items: HcConsultaMedicaEditorVM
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
                                  child: DatePickerTextField(
                                    labelText: "Fecha",
                                    hintText: "Selecciona la fecha de consulta",
                                    lastDate: DateTime.now(),
                                    onDateChanged: (p0) {
                                      _fechaConslCtrl.text = p0.toString();
                                      consultaMedDatosVm
                                          .consultaDatos.fechaConsulta = p0;
                                    },
                                  ),
                                )
                              ]),
                              TableRow(children: [
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _motivoConslCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Escribe el motivo de la consulta.",
                                        labelText: 'Motivo de Consulta'),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _examenFisicoCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText: "Escribe el examen físico.",
                                        labelText: 'Examen físico'),
                                  ),
                                ),
                              ]),
                              TableRow(children: [
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _diagnosticoCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Escribe el diagnóstico presuntivo.",
                                        labelText: 'Diágnostico'),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _tratameintoCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText: "Escribe el tratamiento.",
                                        labelText: 'Tratamiento'),
                                  ),
                                ),
                              ]),
                              TableRow(children: [
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _recomendacionesCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText: "Escribe el examen físico.",
                                        labelText: 'Recomendaciones'),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _observacionesCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText: "Escribe el examen físico.",
                                        labelText: 'Observaciones'),
                                  ),
                                ),
                              ]),
                            ],
                          ),
                          getAutoCompleteMedico(),
                          Row(
                            children: [
                              Expanded(child: getAutoComplete()),
                              TextButton.icon(
                                icon: const Icon(Icons.add),
                                label: const Text('Diagnóstico CIE'),
                                onPressed: () {
                                  consultaMedDatosVm.addDiagnosticoAt(
                                      medDiagnosticoCieSelected);
                                },
                              ),
                            ],
                          ),
                          ValueListenableBuilder<
                              List<MedEvolucionClinicaDiagCieM>>(
                            valueListenable: consultaMedDatosVm
                                .evolClinicaDiagnosticoCieList,
                            builder: (context, value, child) {
                              List<Widget> lWidget = List.empty(growable: true);

                              Column cn = Column(
                                children: lWidget,
                              );

                              for (int indexDisg = 0;
                                  indexDisg < value.length;
                                  indexDisg++) {
                                MedEvolucionClinicaDiagCieM diagMed =
                                    value.elementAt(indexDisg);
                                // Widget para agregar nuevo Diagnostico CIE
                                // consultaMedDatosVm.diagnosticoCieList
                                Text cieText = Text(
                                    "Diagnóstico CIEa: ${"${diagMed.id ?? ""} ${diagMed.medDiagnosticoCieDesc ?? ""}"}");
                                // Boton para remover el objeto.
                                IconButton iButton = IconButton(
                                  icon:
                                      const Icon(Icons.delete_outline_rounded),
                                  tooltip: 'Borrar',
                                  onPressed: () {
                                    consultaMedDatosVm
                                        .removeDiagnosticoAt(indexDisg);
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
                          ValueListenableBuilder<List<HcLaboratorioM>>(
                            valueListenable: consultaMedDatosVm.laboratorioList,
                            builder: (context, value, child) {
                              List<Widget> lWidget = List.empty(growable: true);

                              Column cn = Column(
                                children: lWidget,
                              );

                              for (int indexDisg = 0;
                                  indexDisg < value.length;
                                  indexDisg++) {
                                HcLaboratorioM diagMed =
                                    value.elementAt(indexDisg);
                                // Widget para agregar nuevo Diagnostico CIE
                                // consultaMedDatosVm.diagnosticoCieList
                                LaboratorioEditorV laboEditorV =
                                    LaboratorioEditorV(
                                        histClinicaVmP: histClinicaVmP);
                                Row row = Row(
                                  children: [
                                    Expanded(
                                        child: Padding(
                                      padding: EdgeInsets.all(
                                          GenericTks.paddingEditorTable),
                                      child: laboEditorV,
                                    )),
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

  RawAutocomplete<MedDiagnosticoCieM>? patientAutocomplete;
  //final GlobalKey _patientAutocompleteKey = GlobalKey();
  late MedDiagnosticoCieM medDiagnosticoCieSelected;

  getAutoComplete() {
    return AutocompleteWidget<MedDiagnosticoCieM>(
      searchFunction: (patientTxtSearch) async {
        return consultaMedDatosVm.loadDiagInternacionCie(patientTxtSearch);
      },
      displayStringForOption: (persona) {
        return MedDiagnosticoCieM.toStaticString(persona);
      },
      selectedOption: (selection) {
        consultaMedDatosVm.addDiagnosticoAt(selection);
        medDiagnosticoCieSelected = selection;
      },
      hintText: "Selecciona un diagnóstico CIE.",
    );
  }

  PersonaMedicoDatoM? persMedicoSelected;
  getAutoCompleteMedico() {
    return AutocompleteWidget<PersonaMedicoDatoM>(
        searchFunction: (patientTxtSearch) async {
          // Lógica para buscar personas basado en 'query'
          return consultaMedDatosVm.loadPersonaMedicos(patientTxtSearch);
        },
        displayStringForOption: (persona) => "${persona.descripcion} ",
        selectedOption: (selection) {
          //viewModel.evolClinicaDatos = (selection.toJson());
          persMedicoSelected = selection;
        },
        hintText: "Medico externo.");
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
                .titleLarge), // Slightly larger title
      ),
    );
  }
}
