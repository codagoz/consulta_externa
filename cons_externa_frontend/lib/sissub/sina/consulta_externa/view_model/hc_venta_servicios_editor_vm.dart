import 'package:consulta_externa/sissub/sina/model/hc_evol_clinica_list_m.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_view_i.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_vm.dart';

class VentaServiciosEditorVM<ViewI extends PanelViewI>
    extends PanelVm<HcEvolClinicaListM, ViewI> {
  // Creating a Field/Property
  late String geekName;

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
  saveEditedData() {
    selectedRecord?.isEditing = false;
    baseView?.savedRecord();
  }

  @override
  saveNewData() {
    selectedRecord?.isEditing = false;
    baseView?.savedRecord();
  }

  @override
  cancelEditionData() {}

  @override
  editRecord() {
    selectedRecord?.isEditing = true;
    baseView?.editingRecord();
  }

  @override
  HcEvolClinicaListM addNewRecord() {
    // TODO: implement addNewRecord
    throw UnimplementedError();
  }
}
