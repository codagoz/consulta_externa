import 'package:consulta_externa/sissub/sina/model/hc_signos_vitales_m.dart';
import 'package:flutter/material.dart';
import 'package:sissub_commons/sissub/common/view/components/date_input_textform_field.dart';
import '../../token/generic_tks.dart';
import '../view_model/hc_signos_vitales_vm.dart';
import '../view_model/historia_clinica_vm.dart';

class HcSignosVitalesEditorV extends StatelessWidget {
  final HistoriaClinicaVM histClinicaVmP;
  late HcSignosVitalesEditorVM signosVitalesVM;

  final String titleView = "Signos vitales";
  HcSignosVitalesEditorV({super.key, required this.histClinicaVmP}) {
    signosVitalesVM = HcSignosVitalesEditorVM(histClinicaVm: histClinicaVmP);
  }

  @override
  Widget build(BuildContext context) {
    //Obtenemos el widget del editor de la consulta.

    return ValueListenableBuilder<bool>(
      valueListenable: signosVitalesVM.isEditing,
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
                        tooltip: 'Signos +',
                        onPressed: () {
                          //signosVitalesVM.addNewReceta();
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
                        icon: const Icon(Icons.invert_colors),
                        tooltip: 'Editar Receta +',
                        onPressed: () {
                          signosVitalesVM.editRecord();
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
                        icon: const Icon(Icons.invert_colors),
                        tooltip: 'Orden Servicios +',
                        onPressed: () {
                          signosVitalesVM.editRecord();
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
                        icon: const Icon(Icons.invert_colors),
                        tooltip: 'Orden Servicios +',
                        onPressed: () {
                          signosVitalesVM.editRecord();
                        },
                      ),
                    ],
                  ))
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
                          ValueListenableBuilder<HcSignosVitalesM>(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text("Fecha: ${value.fecha ?? ""}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text("Edad: ${value.edad ?? ""}");
                            },
                          )
                        ]),
                        TableRow(children: [
                          ValueListenableBuilder<HcSignosVitalesM>(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text("Peso: ${value.peso ?? ""}");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text("Talla: ${value.talla ?? ""}");
                            },
                          )
                        ]),
                        TableRow(children: [
                          ValueListenableBuilder<HcSignosVitalesM>(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Fec. Cardiaca: ${value.frecuenciaCardiaca ?? ""} Lpm");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Temperatura: ${value.talla ?? ""} °C");
                            },
                          )
                        ]),
                        TableRow(children: [
                          ValueListenableBuilder<HcSignosVitalesM>(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Fec. Respiratoria: ${value.fecuenciaRespiratoria ?? ""} Rpm");
                            },
                          ),
                          ValueListenableBuilder(
                            valueListenable: signosVitalesVM.selectedRecetaVN,
                            builder: (context, value, child) {
                              return Text(
                                  "Presión Arterial: ${value.presionArterialSistolica ?? ""} Sis. / ${value.presionArterialDiastolica ?? ""} Dias.");
                            },
                          )
                        ]),
                      ],
                    ),
                  ],
                ),
              )),
        ]),
      ),
    );
  }

  Widget getEditor(Widget? consMedWg) {
    TextEditingController _fechaRegCtrl = TextEditingController();
    TextEditingController _edadCtrl = TextEditingController();
    _edadCtrl.text = signosVitalesVM.selectedRoot.edad.toString();
    TextEditingController _pesoCtrl = TextEditingController();
    _pesoCtrl.text = signosVitalesVM.selectedRoot.edad!;
    TextEditingController _tallaCtrl = TextEditingController();
    _tallaCtrl.text = signosVitalesVM.selectedRoot.talla as String;

    TextEditingController _fecCardiacaCtrl = TextEditingController();
    _fecCardiacaCtrl.text =
        signosVitalesVM.selectedRoot.frecuenciaCardiaca! as String;

    TextEditingController _tempCtrl = TextEditingController();
    _tempCtrl.text = signosVitalesVM.selectedRoot.temperatura as String;

    TextEditingController _fecRespiratoriaCtrl = TextEditingController();
    _fecRespiratoriaCtrl.text =
        signosVitalesVM.selectedRoot.fecuenciaRespiratoria as String;
    TextEditingController _presionArteriaSisCtrl = TextEditingController();
    _presionArteriaSisCtrl.text =
        signosVitalesVM.selectedRoot.presionArterialSistolica as String;
    TextEditingController _presionArteriaDiaCtrl = TextEditingController();
    _presionArteriaDiaCtrl.text =
        signosVitalesVM.selectedRoot.presionArterialDiastolica as String;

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
                          signosVitalesVM.selectedRoot.fecha =
                              _fechaRegCtrl.text as DateTime?;
                          signosVitalesVM.selectedRoot.edad = _edadCtrl.text;
                          signosVitalesVM.selectedRoot.peso =
                              _pesoCtrl.text as double?;
                          signosVitalesVM.selectedRoot.talla =
                              _tallaCtrl.text as double?;
                          signosVitalesVM.selectedRoot.frecuenciaCardiaca =
                              _fecCardiacaCtrl.text as double?;
                          signosVitalesVM.selectedRoot.fecuenciaRespiratoria =
                              _fecRespiratoriaCtrl.text;
                          signosVitalesVM
                                  .selectedRoot.presionArterialSistolica =
                              _presionArteriaSisCtrl.text as double?;
                          signosVitalesVM
                                  .selectedRoot.presionArterialDiastolica =
                              _presionArteriaDiaCtrl.text as double?;
                          signosVitalesVM.saveNewData();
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
                              signosVitalesVM.cancelEditionData();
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
                                  child: DateInputTextFormField(
                                    isRequired: true,
                                    daySelected: DateTime.now(),
                                    controller: _fechaRegCtrl,
                                    onDateSelected: (p0) {},
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _edadCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Revisa la edad actual del paciente.",
                                        labelText: 'Edad del paciente'),
                                  ),
                                )
                              ]),
                              TableRow(children: [
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _pesoCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Escribe el peso del paciente.",
                                        labelText: 'Peso del paciente'),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _tallaCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Escribe la talla del paciente.",
                                        labelText: 'Talla del paciente'),
                                  ),
                                ),
                              ]),
                              TableRow(children: [
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _fecCardiacaCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Escribe la frecuencia cardiaca del paciente.",
                                        labelText:
                                            'Ferecuencia cardiaca del paciente.'),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _tempCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Escribe la temperatura del paciente.",
                                        labelText: 'Temperatura del paciente'),
                                  ),
                                ),
                              ]),
                              TableRow(children: [
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: TextField(
                                    controller: _fecRespiratoriaCtrl,
                                    decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText:
                                            "Escribe la temperatura del paciente.",
                                        labelText: 'Temperatura del paciente'),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(
                                      GenericTks.paddingEditorTable),
                                  child: Column(
                                    children: [
                                      const Text("Presión Arterial:"),
                                      TextField(
                                        controller: _presionArteriaSisCtrl,
                                        decoration: const InputDecoration(
                                            border: OutlineInputBorder(),
                                            hintText:
                                                "Escribe la presión arterial sistólica.",
                                            labelText: 'Sistólica'),
                                      ),
                                      TextField(
                                        controller: _presionArteriaDiaCtrl,
                                        decoration: const InputDecoration(
                                            border: OutlineInputBorder(),
                                            hintText:
                                                "Escribe la presión arterial diastólica.",
                                            labelText: 'Diastólica'),
                                      )
                                    ],
                                  ),
                                ),
                              ]),
                            ],
                          ),
                        ],
                      ),
                    )),
              ),
            ],
          ),
        ));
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
