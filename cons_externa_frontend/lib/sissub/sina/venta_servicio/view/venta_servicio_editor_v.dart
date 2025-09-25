import 'package:consulta_externa/sissub/sina/consulta_externa/view/historia_clinica_v.dart';
import 'package:consulta_externa/sissub/sina/model/hc_persona_paciente_dato_m.dart';
import 'package:consulta_externa/sissub/sina/model/producto_servicio_m.dart';
import 'package:sissub_commons/sissub/common/shared/events/base_abm_evt.dart';
import 'package:sissub_commons/sissub/common/shared/events/event_bus.dart';
import 'package:sissub_commons/sissub/common/view/base_v.dart';
import 'package:sissub_commons/sissub/common/view/panel_v.dart';
import 'package:sissub_commons/sissub/common/view_model/panel_list_view_i.dart';
import 'package:flutter/material.dart';
import '../../common/shared/consulta_editor_evt.dart';
import '../../model/compra_venta_servicio_m.dart';
import '../view_model/venta_servicio_editor_vm.dart';

class VentaServicioEditorV extends StatefulWidget {
  final CompraVentaServicioM? laboratorioM;
  final ShapeBorder? shape;
  const VentaServicioEditorV({super.key, this.laboratorioM, this.shape});
  @override
  State<VentaServicioEditorV> createState() => _VentaServicioEditorVState();
}

class _VentaServicioEditorVState extends PanelV<
    VentaServicioEditorVM<_VentaServicioEditorVState>,
    VentaServicioEditorV> implements PanelListViewI {
  _VentaServicioEditorVState()
      : super(
            viewModel: VentaServicioEditorVM(), title: "Registro de servicio") {
    viewModel.baseView = this;
  }

  @override
  void initState() {
    //addServiceCard(); //Initialize with 1 item
    super.initState();
    //loadAppBarData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // do what you want here
      registerEventBussListener();
      loadAppBarData(this);
    });
  }

  Future loadAppBarData(BaseV base) async {
    // Update title:
    // Provider.of<AppBarData>(context).updateTitle(base.title);
    // Update leading icon:
    // Provider.of<AppBarData>(context).leadingIcon = base.leadingIcon;
    // Update actions:
    // Provider.of<AppBarData>(context).actions = base.actions;
  }

  @override
  Widget build(BuildContext context) {
    //viewModel.selectedRoot = widget.laboratorioM;
    return Scaffold(
        resizeToAvoidBottomInset: false, //new line
        drawer: _drawer(),
        appBar: _appBar(),
        body: Column(children: [
          Row(children: [Expanded(child: getPatientAutocomplete())]),
          Expanded(child: getProdServAutocomplete()),
        ]));
  }

  _appBar() {
    return AppBar(
      title: const Text("Venta de servicios"),
      actions: [
        IconButton(
          icon: const Icon(Icons.save),
          tooltip: "Guardar la prestación.",
          onPressed: () {
            viewModel.saveNewData();
          },
        )
      ],
    );
  }

  _drawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            child: Column(
              children: [
                Expanded(
                  child: Image.asset('images/logo.png'),
                ),
              ],
            ),
          ),
          ListTile(
            title: const Text(
              'Obtener mi turno',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
            leading: const Icon(
              Icons.local_hospital_outlined,
              color: Colors.red,
            ),
            onTap: () {
              Navigator.pushNamed(context, '/misSepts');
            },
          ),
          ListTile(
            title: const Text('Mis fichas',
                style:
                    TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            leading: const Icon(
              Icons.list,
              color: Colors.red,
            ),
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MyHistoriaClinica()));
            },
          ),
        ],
      ),
    );
  }

  Widget getProdServAutocomplete() {
    return ValueListenableBuilder<List<ProductoServicioListM>>(
      valueListenable: viewModel.prodList,
      builder: (context, pValueLv, child) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: pValueLv.length,
          itemBuilder: (context, index) {
            if (pValueLv.isEmpty) {
              return const Text("No hay datos");
            }
            return CheckboxListTile(
              value: pValueLv.elementAt(index).activo,
              title: Text(ProductoServicioListM.toStaticString(
                  pValueLv.elementAt(index))),
              onChanged: (value) {
                viewModel.productSelected(pValueLv.elementAt(index));
              },
            );
          },
        );
      },
    );
  }

  String _patientTxtSearch = '';
  RawAutocomplete<PerPersonaPacienteNaturalM>? patientAutocomplete;
  final TextEditingController _patientEditingCtrl = TextEditingController();
  final FocusNode _patientFocusNode = FocusNode();
  final GlobalKey _patientAutocompleteKey = GlobalKey();

  getPatientAutocomplete() {
    patientAutocomplete = RawAutocomplete<PerPersonaPacienteNaturalM>(
      key: _patientAutocompleteKey,
      focusNode: _patientFocusNode,
      textEditingController: _patientEditingCtrl,
      displayStringForOption: (option) =>
          PerPersonaPacienteNaturalM.toStaticString(option),
      optionsBuilder: (TextEditingValue textEditingValue) async {
        if (_patientTxtSearch == textEditingValue.text) {
          return [];
        }
        _patientTxtSearch = textEditingValue.text;
        return viewModel.findPatientList(_patientTxtSearch);
      },
      onSelected: (PerPersonaPacienteNaturalM selection) {
        viewModel.selectedRecord?.receptorId = selection.id;
        viewModel.selectedRecord?.receptorDesc =
            PerPersonaPacienteNaturalM.toStaticString(selection);
      },
      optionsViewBuilder: (BuildContext context,
          void Function(PerPersonaPacienteNaturalM) onSelected,
          Iterable<PerPersonaPacienteNaturalM> options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4.0,
            child: SizedBox(
              height: 200,
              child: ListView.builder(
                itemBuilder: (context, index) => ListTile(
                  title: Text(PerPersonaPacienteNaturalM.toStaticString(
                      options.elementAt(index))),
                  onTap: () {
                    onSelected(options.elementAt(index));
                  },
                ),
                itemCount: options.length,
              ),
            ),
          ),
        );
      },
      fieldViewBuilder: (context, txtController, focusNode, onFieldSubmitted) {
        return TextFormField(
          controller: txtController,
          focusNode: focusNode,
          onFieldSubmitted: (value) {
            onFieldSubmitted();
          },
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: const Icon(Icons.search),
            hintText: "Selecciona un paciente.",
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {},
            ),
          ),
          validator: (value) {
            if (value!.isEmpty) {
              return 'Por favor, un paciente';
            }
            return null;
          },
        );
      },
    );
    return patientAutocomplete;
  }

  Widget getAgendasList() {
    return ValueListenableBuilder<List<ProductoServicioListM>>(
      valueListenable: viewModel.prodList,
      builder: (context, pValueLv, child) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: pValueLv.length,
          itemBuilder: (context, index) {
            if (pValueLv.isEmpty) {
              return const Text("No hay datos");
            }
            return CheckboxListTile(
              value: pValueLv.elementAt(index).activo,
              title: Text(ProductoServicioListM.toStaticString(
                  pValueLv.elementAt(index))),
              onChanged: (value) {
                viewModel.productSelected(pValueLv.elementAt(index));
              },
            );
          },
        );
      },
    );
  }

  Widget getAgendasReservasList() {
    return ValueListenableBuilder<List<ProductoServicioListM>>(
      valueListenable: viewModel.prodList,
      builder: (context, pValueLv, child) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: pValueLv.length,
          itemBuilder: (context, index) {
            if (pValueLv.isEmpty) {
              return const Text("No hay datos");
            }
            return CheckboxListTile(
              value: pValueLv.elementAt(index).activo,
              title: Text(ProductoServicioListM.toStaticString(
                  pValueLv.elementAt(index))),
              onChanged: (value) {
                viewModel.productSelected(pValueLv.elementAt(index));
              },
            );
          },
        );
      },
    );
  }

  List<DataRow> _rowList = [];
  void _addRowDetail() {
    // Built in Flutter Method.
    setState(() {});
  }

  void registerEventBussListener() {
    eventBus.on<ConsultaEditorEvt>().listen((event) {
      int eventTypeId = event.typeEvt;
      if (BaseAbmEvt.SavedRecord == eventTypeId) {
        setState(() {
          viewModel.isEditing = false;
        });
      }
    });
  }

  @override
  void savedRecord() {
    setState(() {
      viewModel.isEditing = false;
    });
  }

  @override
  void editingRecord() {
    setState(() {
      viewModel.isEditing = true;
    });
  }
}
