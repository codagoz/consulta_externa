import 'package:consulta_externa/sissub/sina/consulta_externa/view/hc_receta_medica_editor_v.dart';
import 'package:consulta_externa/sissub/sina/view/common/auto_complete_widget.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
import 'package:sissub_commons/sissub/common/tokens/evol_clinica_tipo_consulta_tks.dart';
import 'package:sissub_commons/sissub/common/tokens/gen_tokens.dart';
import 'package:sissub_commons/sissub/common/view/panel_list_v.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_list_view_i.dart';
import 'package:flutter/material.dart';
import 'hc_consulta_medica_editor_v.dart';
import 'hc_paciente_datos_v.dart';
import '../view_model/historia_clinica_vm.dart';

class MyHistoriaClinica extends StatefulWidget {
  const MyHistoriaClinica({Key? key}) : super(key: key);

  @override
  HistoriaClinicaV createState() => HistoriaClinicaV();
}

class HistoriaClinicaV<dto extends BaseM>
    extends PanelListV<HistoriaClinicaVM<HistoriaClinicaV>, MyHistoriaClinica>
    implements PanelListViewI {
  HistoriaClinicaV()
      : super(viewModel: HistoriaClinicaVM(), title: "Registro de HC");

  @override
  void initState() {
    //addServiceCard(); //Initialize with 1 item
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //Mostramos datos de pacientes.
    return Scaffold(
        resizeToAvoidBottomInset: false, //new line
        appBar: getToolBar(),
        body: ValueListenableBuilder<List<dynamic>>(
          valueListenable: viewModel.evolClinicaList,
          builder: (context, value, child) {
            return ListView.builder(
              itemCount: viewModel.evolClinicaList.value.length,
              itemBuilder: (BuildContext context, int index) {
                var elementAt =
                    viewModel.evolClinicaList.value.elementAt(index);
                String? tipoRegistroVar =
                    elementAt["tipoRegistroId"] as String?;

                if (tipoRegistroVar == GenTokens.GenericTokens) {
                  HcPacienteDatosEditorV pacienteDatosEditorV =
                      HcPacienteDatosEditorV(histClinicaVmP: (viewModel));
                  viewModel.pacienteDatosVm =
                      pacienteDatosEditorV.pacienteDatosVm;
                  pacienteDatosEditorV.pacienteDatosVm.pacienteId =
                      elementAt["id"] as String;
                  return pacienteDatosEditorV;
                }
                if (tipoRegistroVar ==
                        EvolClinicaTipoConsultaTks.consulta_nueva ||
                    tipoRegistroVar ==
                        EvolClinicaTipoConsultaTks.consulta_repetica) {
                  HcConsultaMedicaEditorV consultaEditorV =
                      HcConsultaMedicaEditorV(histClinicaVmP: (viewModel));
                  consultaEditorV.consultaMedDatosVm.clinicEvolData = elementAt;
                  return consultaEditorV;
                } else if (tipoRegistroVar ==
                    EvolClinicaTipoConsultaTks.consulta_nueva) {
                  return RecetaMedicaEditorV(histClinicaVmP: viewModel);
                }
                return Text("sin datos...");
              },
            );
          },
        ));
  }

  Widget getDatosPacientes() {
    HcPacienteDatosEditorV pacienteDatosEditorV =
        HcPacienteDatosEditorV(histClinicaVmP: (viewModel));
    viewModel.pacienteDatosVm = pacienteDatosEditorV.pacienteDatosVm;
    return pacienteDatosEditorV;
  }

  Widget getListView() {
    return ListView.builder(
      itemCount: viewModel.evolClinicaList.value.length,
      itemBuilder: (context, index) {
        var dato = viewModel.evolClinicaList.value.elementAt(index);
        // if (dato.tipoRegistroId == EvolClinicaTipoTks.consulta_nueva) {
        //   return HcConsultaMedicaEditorV(histClinicaVmP: viewModel);
        // }
        return ListTile(
          title: Text((index) as String),
        );
      },
    );
  }

  AppBar getToolBar() {
    return AppBar(
      actions: [
        Expanded(
          child: getPatientAutocomplete(),
        ),
        IconButton(
          icon: Icon(
            Icons.add_card,
            color: Colors.red,
          ),
          onPressed: () {
            viewModel.addNewConsultaMedica();
          },
        ),
      ],
    );
  }

  @override
  void savedRecord() {
    // TODO: implement savedData
  }

  @override
  void editingRecord() {
    // TODO: implement editingRecord
  }

  getPatientAutocomplete() {
    return AutocompleteWidget(
        searchFunction: (patientTxtSearch) async {
          // Lógica para buscar personas basado en 'query'
          return viewModel.findPatientList(patientTxtSearch);
        },
        displayStringForOption: (persona) =>
            "${persona.nombre} ${persona.apPaterno} ${persona.apMaterno}",
        selectedOption: (selection) {
          viewModel.evolClinicaDatos = (selection.toJson());
        },
        hintText: "Seleccione al paciente.");
  }
}
