import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../login/view/mensaje_v.dart';
import 'package:fl_chart/fl_chart.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

// Define data structure for a bar group
class DataItem {
  int x;
  double y1;
  double y2;
  double y3;
  DataItem(
      {required this.x, required this.y1, required this.y2, required this.y3});
}

class _MainPageState extends State<MainPage> {
  // Generate some dummy data for the cahrt
  // This will be used to draw the red line
  final List<FlSpot> dummyData1 = List.generate(8, (index) {
    return FlSpot(index.toDouble(), index * Random().nextDouble());
  });

  // This will be used to draw the orange line
  final List<FlSpot> dummyData2 = List.generate(8, (index) {
    return FlSpot(index.toDouble(), index * Random().nextDouble());
  });

  // This will be used to draw the blue line
  final List<FlSpot> dummyData3 = List.generate(8, (index) {
    return FlSpot(index.toDouble(), index * Random().nextDouble());
  });

  // Generate dummy data to feed the chart
  final List<DataItem> _myData = List.generate(
      30,
      (index) => DataItem(
            x: index,
            y1: Random().nextInt(20) + Random().nextDouble(),
            y2: Random().nextInt(20) + Random().nextDouble(),
            y3: Random().nextInt(20) + Random().nextDouble(),
          ));
  @override
  Widget build(BuildContext context) {
    return _body(context);
  }

  String _selectedItem = 'Item 1';
  _body(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: Card(
          child: Container(
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  Card(
                    child: Column(children: [
                      const Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Puntos de atención")),
                      DropdownButton<String>(
                        isExpanded: true,
                        value: _selectedItem,
                        items: [
                          DropdownMenuItem(
                              child: Text('Consultorio 1'), value: 'Item 1'),
                          DropdownMenuItem(
                              child: Text('Consultorio 2'), value: 'Item 2'),
                          DropdownMenuItem(
                              child: Text('Consultorio 3'), value: 'Item 3'),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedItem = value!;
                          });
                        },
                      )
                    ]),
                  ),
                  getAutoComplete(context),
                  Card(
                    child: Column(children: [
                      const Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Lista de paciente en espera")),
                      getList(context),
                    ]),
                  )
                ],
              )),
        )),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: chartToRun()),
                    Expanded(child: chartToRunLineChart()),
                  ],
                ),
              ),
              // Column(
              //   children: <Widget>[
              //     Text('Deliver features faster'),
              //     Text('Craft beautiful UIs'),
              //     Expanded(
              //       flex: 2,
              //       child: FittedBox(
              //         child: FlutterLogo(),
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ],
    );
  }

  static const List<String> _kOptions = <String>[
    'aardvark',
    'bobcat',
    'chameleon',
  ];

  Widget getAutoComplete(BuildContext context) {
    return Autocomplete<String>(
      fieldViewBuilder:
          ((context, textEditingController, focusNode, onFieldSubmitted) =>
              TextFormField(
                // exposed text field
                decoration: const InputDecoration(
                    hintText: 'Busca un paciente...'), // placeholder text
              )),
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text == '') {
          return const Iterable<String>.empty();
        }
        return _kOptions.where((String option) {
          return option.contains(textEditingValue.text.toLowerCase());
        });
      },
      onSelected: (String selection) {
        debugPrint('You just selected $selection');
      },
    );
  }

  final List<String> entries = <String>['A', 'B', 'C'];
  final List<int> colorCodes = <int>[600, 500, 100];

  Widget getList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: entries.length,
      shrinkWrap: true,
      itemBuilder: (context, int index) {
        return ListTile(
          title: Text('Elemento ${entries[index]}'),
          onTap: () {
            // Cambia el color de la fila seleccionada
            setState(() {
              if (index % 2 == 0) {
                entries[index];
              } else {
                entries[index];
              }
            });
          },
        );
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(),
    );
  }

  Widget chartToRun() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      child: LineChart(
        LineChartData(
          borderData: FlBorderData(show: false),
          lineBarsData: [
            // The red line
            LineChartBarData(
              spots: dummyData1,
              isCurved: true,
              barWidth: 3,
              color: Colors.indigo,
            ),
            // The orange line
            LineChartBarData(
              spots: dummyData2,
              isCurved: true,
              barWidth: 3,
              color: Colors.red,
            ),
            // The blue line
            LineChartBarData(
              spots: dummyData3,
              isCurved: false,
              barWidth: 3,
              color: Colors.blue,
            )
          ],
        ),
      ),
    );
  }

  Widget chartToRunLineChart() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: BarChart(BarChartData(
          borderData: FlBorderData(
              border: const Border(
            top: BorderSide.none,
            right: BorderSide.none,
            left: BorderSide(width: 1),
            bottom: BorderSide(width: 1),
          )),
          groupsSpace: 10,
          barGroups: [
            BarChartGroupData(x: 1, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 10, width: 15, color: Colors.amber),
            ]),
            BarChartGroupData(x: 2, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 10, width: 15, color: Colors.amber),
            ]),
            BarChartGroupData(x: 3, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 15, width: 15, color: Colors.amber),
            ]),
            BarChartGroupData(x: 4, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 10, width: 15, color: Colors.amber),
            ]),
            BarChartGroupData(x: 5, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 11, width: 15, color: Colors.amber),
            ]),
            BarChartGroupData(x: 6, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 10, width: 15, color: Colors.amber),
            ]),
            BarChartGroupData(x: 7, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 10, width: 15, color: Colors.amber),
            ]),
            BarChartGroupData(x: 8, barRods: [
              BarChartRodData(
                  fromY: 0, toY: 10, width: 15, color: Colors.amber),
            ]),
          ])),
    );
  }

  final List<Map<String, dynamic>> _pacientesEnEspera = [
    {"nombre": "Juan Pérez", "fecha": "2023-07-20", "hora": "10:00"},
    {"nombre": "María López", "fecha": "2023-07-21", "hora": "11:00"},
    {"nombre": "Pedro Sánchez", "fecha": "2023-07-22", "hora": "12:00"}
  ];

  // Método para construir la lista de pacientes en espera
  Widget _buildPacientesEnEspera() {
    return ListView.builder(
      itemCount: _pacientesEnEspera.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(_pacientesEnEspera[index]["nombre"]),
          subtitle: Text(
              "Fecha: ${_pacientesEnEspera[index]["fecha"]}\nHora: ${_pacientesEnEspera[index]["hora"]}"),
        );
      },
    );
  }

  _drawer(BuildContext context) {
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
          ),
          // ListTile(
          //   title: const Text('Mis derivaciones',
          //       style:
          //           TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          //   leading: const Icon(
          //     Icons.my_library_add,
          //     color: Colors.red,
          //   ),
          //   onTap: () {
          //     Navigator.pushNamed(context, '/misderivaciones');
          //   },
          // ),
          ListTile(
            title: const Tooltip(
                message: "Punto de reclamo y atención al usuario",
                child: Text('Punto de reclamo',
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold))),
            leading: const Icon(
              Icons.mail,
              color: Colors.red,
            ),
            onTap: () {
              Navigator.pushNamed(context, '/sugerencias');
            },
          ),
          ListTile(
            title: const Tooltip(
                message: "Deberes y derechos del asegurado",
                child: Text('Deberes y derechos del asegurado',
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold))),
            leading: const Icon(
              Icons.mail,
              color: Colors.red,
            ),
            onTap: () {
              _launchURL();
            },
          ),
          ListTile(
            hoverColor: Colors.blue.shade900,
            title: const Text('Salir',
                style:
                    TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
            leading: const Icon(Icons.logout, color: Colors.blue),
            onTap: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                  '/login', (Route<dynamic> route) => false);
            },
          ),
        ],
      ),
    );
  }

  goToMisFichas(BuildContext context) {
    // Navigator.push(
    //     context,
    //     MaterialPageRoute(
    //         builder: (context) => MisFichas(
    //               fichaId: -1,
    //             )));
  }

  final _url =
      "https://www.ssutarija.org.bo/2022/12/02/deberes-y-derechos-de-los-pacientes/";

  void _launchURL() async => await canLaunchUrlString(_url)
      ? await launchUrlString(_url)
      : throw 'Could not launch $_url';

  goToPuntoReclamo(BuildContext context) {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => const MensajePage()));
  }
}
