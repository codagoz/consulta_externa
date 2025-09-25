import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sissub_commons/sissub/common/utils/date_format_converter.dart';
import '../../model/hc_persona_paciente_dato_m.dart';
import '../view_model/hc_paciente_datos_vm.dart';
import '../view_model/historia_clinica_vm.dart';

class HcPacienteDatosEditorV extends StatelessWidget {
  late PacienteDatosEditorVM pacienteDatosVm;
  final HistoriaClinicaVM histClinicaVmP;

  HcPacienteDatosEditorV({Key? key, required this.histClinicaVmP}) {
    pacienteDatosVm = PacienteDatosEditorVM(histClinicaVm: histClinicaVmP);
  }

  @override
  Widget build(BuildContext context) {
    return getRedeableEditor(context);
  }

  Widget getRedeableEditor(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [],
        ),
        Card(
          // This ensures that the Card's children (including the ink splash) are clipped correctly.
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: FittedBox(
                  fit: BoxFit
                      .contain, // Ajusta el hijo para que quepa dentro de las restricciones
                  child: Image.network(
                      cacheHeight: 120,
                      cacheWidth: 100,
                      height: 120,
                      width: 100,
                      'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg'),
                ),
              ),
              Expanded(
                flex: 5,
                child: Table(
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(2),
                    2: FlexColumnWidth(1),
                    3: FlexColumnWidth(2),
                    4: FlexColumnWidth(1),
                    5: FlexColumnWidth(2),
                  },
                  children: [
                    TableRow(children: [
                      const Text(
                        "Nombre:",
                        textAlign: TextAlign.right,
                      ),
                      ValueListenableBuilder<PerPersonaPacienteNaturalM>(
                        valueListenable: pacienteDatosVm.pacienteDatosVn,
                        builder: (context, value, child) {
                          return Text(
                            value.entidad?.descripcion ?? "",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.left,
                          );
                        },
                      ),
                      const Text(
                        "Edad:",
                        textAlign: TextAlign.right,
                      ),
                      ValueListenableBuilder<PerPersonaPacienteNaturalM>(
                        valueListenable: pacienteDatosVm.pacienteDatosVn,
                        builder: (context, value, child) {
                          var fechaNacV = value.fechaNac ?? DateTime.now();
                          return Text(
                            DateFormaConverter.getEdadToString(
                                fechaNacV, DateTime.now()),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.left,
                          );
                        },
                      ),
                      const Text(
                        "Codigo HC:",
                        textAlign: TextAlign.right,
                      ),
                      ValueListenableBuilder<PerPersonaPacienteNaturalM>(
                        valueListenable: pacienteDatosVm.pacienteDatosVn,
                        builder: (context, value, child) {
                          return Text(
                            value.codigoHc ?? "",
                            textAlign: TextAlign.left,
                          );
                        },
                      ),
                    ]),
                    TableRow(children: [
                      Container(
                          alignment: Alignment.centerRight,
                          child: const Text(
                            "Alergias: ",
                            textAlign: TextAlign.right,
                          )),
                      ValueListenableBuilder<PerPersonaPacienteNaturalM>(
                        valueListenable: pacienteDatosVm.pacienteDatosVn,
                        builder: (context, value, child) {
                          return Text(
                            "",
                            textAlign: TextAlign.left,
                          );
                        },
                      ),
                      Container(
                          alignment: Alignment.centerRight,
                          child: const Text(
                            "Grupo Sangüineo:",
                            textAlign: TextAlign.right,
                          )),
                      ValueListenableBuilder<PerPersonaPacienteNaturalM>(
                        valueListenable: pacienteDatosVm.pacienteDatosVn,
                        builder: (context, value, child) {
                          return Text(
                            value.tipoSangreDesc ?? "",
                            textAlign: TextAlign.left,
                          );
                        },
                      ),
                      Container(
                          alignment: Alignment.centerRight,
                          child: const Text(
                            "Grupo Sangüineo:",
                            textAlign: TextAlign.left,
                          )),
                      const Text("ORH +"),
                    ]),
                  ],
                ),
              ),
              Column(mainAxisAlignment: MainAxisAlignment.start, children: [
                IconButton(
                  icon: const Icon(Icons.monitor_heart),
                  tooltip: 'Signos vitales',
                  onPressed: () {
                    histClinicaVmP.addNewSignosVitales();
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.add_card_rounded),
                  tooltip: 'Nueva consulta',
                  onPressed: () {
                    histClinicaVmP.addNewConsultaMedica();
                  },
                ),
              ])
            ],
          ),
        ),
      ],
    );
  }
}
