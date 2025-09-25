import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DialogFuture {
  //  var now = new DateTime.now();
  //   var formatter = new DateFormat('dd-MM-yyyy');
  //   String formattedTime = DateFormat('kk:mm:a').format(now);
  //   String formattedDate = formatter.format(now)

  Future<String?> showDiaglo(
      BuildContext context,
      String especialidad,
      String medicoDesc,
      String horarioDesc,
      int numero,
      DateTime fechaAtencion) {
    String fecha = DateFormat('dd-MM-yyyy').format(fechaAtencion);
    String hora = DateFormat('kk:mm:a').format(fechaAtencion);

    return showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Column(
          children: [
            const Text('Confirma tú selección'),
            Divider(
              height: 5,
              color: Colors.red[800],
              thickness: 5,
            ),
          ],
        ),
        content: Container(
          height: 240,
          alignment: Alignment.centerLeft,
          child: Column(
            children: [
              Text(medicoDesc),
              const SizedBox(
                height: 2,
              ),
              const Text('ESPECIALIDAD'),
              Text(
                ' $especialidad',
                style: TextStyle(
                    color: Colors.blue.shade900,
                    fontSize: 14,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 2,
              ),
              Text('FICHA: $numero',
                  style: const TextStyle(
                      color: Colors.red,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(
                height: 2,
              ),
              const Text('FECHA Y HORA DE ATENCIÓN'),
              Text('Fecha: $fecha',
                  style: TextStyle(
                      color: Colors.blue.shade900,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              Text('Hora: $hora',
                  style: TextStyle(
                      color: Colors.blue.shade900,
                      fontSize: 18,
                      fontWeight: FontWeight.bold))
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.end,
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'NO'),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'OK'),
            child: const Text('Si quiero'),
          ),
        ],
      ),
    );
  }

  Future<String?> showMesage(
      BuildContext context, String title, String messageDesc) {
    return showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Column(
          children: [
            Text(title),
            Divider(
              height: 5,
              color: Colors.red[800],
              thickness: 5,
            ),
          ],
        ),
        content: Container(
          alignment: Alignment.center,
          height: 80,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                height: 10,
              ),
              Text(
                ' $messageDesc',
                style: TextStyle(
                    color: Colors.blue.shade900,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.end,
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'NO'),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'OK'),
            child: const Text('Si quiero'),
          ),
        ],
      ),
    );
  }
}
