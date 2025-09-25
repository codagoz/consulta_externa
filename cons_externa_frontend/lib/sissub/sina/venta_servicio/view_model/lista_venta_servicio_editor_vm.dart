import 'package:consulta_externa/sissub/sina/model/compra_venta_serv_det_m.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_list_view_i.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_list_vm.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_view_i.dart';
import '../../model/compra_venta_servicio_m.dart';
import '../../model/producto_servicio_m.dart';

class ListaVentaServicioEditorVM<ViewI extends PanelViewI>
    extends PanelListVm<CompraVentaServDetM, PanelListViewI> {
  // Creating a Field/Property
  late String geekName;

  List<ProductoServicioListM> prodList = List.empty(growable: true);

  CompraVentaServicioM? _selectedDet;

  CompraVentaServicioM? get selectedRoot => _selectedDet;

  @override
  void initData() {
    super.initData();
    _loadSaleServices();
  }

  void _loadSaleServices() {}

  set selectedRoot(CompraVentaServicioM? value) {
    _selectedDet = value;
    if (value == null) {
      masterList = List.empty(growable: true);
    } else {
      masterList = value.detalleList;
    }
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
  saveEditedData() {
    baseView?.savedRecord();
  }

  @override
  saveNewData() {
    baseView?.savedRecord();
  }

  @override
  cancelEditionData() {}

  @override
  editRecord() {
    baseView?.editingRecord();
  }

  @override
  void loadMasterList() {
    masterList = selectedRoot?.detalleList ?? List.empty(growable: true);
  }

  void buscarVentaServicio(String text) {}
  @override
  CompraVentaServDetM addNewRecord() {
    // TODO: implement addNewRecord
    throw UnimplementedError();
  }
}
