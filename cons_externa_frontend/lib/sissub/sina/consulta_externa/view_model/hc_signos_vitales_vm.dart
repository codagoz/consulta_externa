import 'package:consulta_externa/sissub/sina/consulta_externa/view_model/historia_clinica_vm.dart';
import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_list_m.dart';
import 'package:consulta_externa/sissub/sina/model/hc_signos_vitales_m.dart';
import 'package:flutter/material.dart';

class HcSignosVitalesEditorVM {
  // Creating a Field/Property
  late String geekName;
  final HistoriaClinicaVM histClinicaVm;

  ValueNotifier<bool> isEditing = ValueNotifier(false);

  ValueNotifier<bool> isNewRecord = ValueNotifier(false);

  ValueNotifier<HcSignosVitalesM> selectedRecetaVN =
      ValueNotifier(HcSignosVitalesM.empty());

  set recetaMedicaDetM(HcSignosVitalesM value) {}

  HcSignosVitalesEditorVM({required this.histClinicaVm}) {}

  HcSignosVitalesM get selectedRoot => selectedRecetaVN!.value;

  set selectedRoot(HcSignosVitalesM value) {
    selectedRecetaVN?.value = value;
  }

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
    // TODO: implement editRecord
    isEditing.value = true;
  }
}
