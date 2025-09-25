import 'dart:async';
import 'package:another_flushbar/flushbar.dart';
import 'package:sissub_commons/sissub/common/model/message/message_string_m.dart';
import 'package:flutter/material.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../model/message/sugerencia_message_m.dart';
import '../../service/afiliados_services.dart';
import '../../shared/circle_avatar.dart';
import '../../shared/loading.dart';

class Todo {
  String title;
  String description;

  Todo(this.title, this.description);
}

class MensajePage extends StatefulWidget {
  const MensajePage({Key? key}) : super(key: key);

  @override
  _MensajePageState createState() => _MensajePageState();
}

class _MensajePageState extends State<MensajePage> {
  final subjectCtrl = TextEditingController();
  final bodyCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();

  late SugerenciaMessageM userRequest;
  late AfiliadosServices afiliadosServ;

  String dateStr = "";

  bool isLoguin = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    afiliadosServ = AfiliadosServices();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sugerencias y reclamos'),
        actions: const <Widget>[CircleAvatarWidget()],
      ),
      body: _body(context),
    );
  }

  _body(BuildContext context) {
    return SafeArea(
        minimum: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
            child: isLoguin
                ? const Loading("Iniciando ...por favor espere")
                : _webScreen(context)));
  }

  _movilScreen(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(children: [
            Card(
              margin: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[_images(), _titulo(), _formUsuer(context)],
              ),
            )
          ])),
    );
  }

  _webScreen(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 500,
        height: 800,
        child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              Card(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[_titulo(), _formUsuer(context)],
                ),
              )
            ])),
      ),
    );
  }

  _images() {
    return const SizedBox(
      height: 100,
      child: Image(
        image: AssetImage('images/logo.png'),
      ),
    );
  }

  _titulo() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Center(
            child: Text(
              "SEGURO SOCIAL UNIVERSITARIO",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
            ),
          ),
          Text("TARIJA",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                  color: Colors.blueGrey))
        ],
      ),
    );
  }

  _formUsuer(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(2.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextFormField(
                controller: subjectCtrl,
                autofocus: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Asunto';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  icon: Icon(Icons.person_pin),
                  hintText: 'Resumen del mensaje',
                  labelText: 'Resumen del mensaje *',
                ),
              ),
              TextFormField(
                controller: bodyCtrl,
                autofocus: false,
                minLines: 10,
                maxLines: 50,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Mensaje';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  icon: Icon(Icons.person_pin),
                  hintText: 'Escriba el mensaje a enviar',
                  labelText: 'Escriba el mensaje a enviar *',
                ),
              ),
              const SizedBox(
                height: 8.0,
              ),
              enviarSugerenciaBtn(context),
              const SizedBox(
                height: 8.0,
              )
            ],
          ),
        ),
      ),
    );
  }

  final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.black87,
    backgroundColor: Colors.red[800],
    minimumSize: const Size(600, 30),
    padding: const EdgeInsets.symmetric(horizontal: 5),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
  );

  enviarSugerenciaBtn(BuildContext context) {
    return ElevatedButton(
      style: raisedButtonStyle,
      onPressed: () {
        sendSuggest(context);
      },
      child: const Text(
        'Enviar',
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.0),
      ),
    );
  }

  btnTurotial(BuildContext context) {
    return TextButton(
      onPressed: () {
        _launchURL();
      },
      child: const Row(
        children: [
          Icon(Icons.book_online_outlined),
          Text(
            'Manual de usuario',
            style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
                fontSize: 16.0),
          ),
        ],
      ),
    );
  }

  sendSuggest(BuildContext context) {
    final form = formKey.currentState;
    if (form!.validate()) {
      setState(() {
        isLoguin = true;
      });
      userRequest =
          SugerenciaMessageM(subject: subjectCtrl.text, body: bodyCtrl.text);

      final Future<MessageStringM> respose =
          afiliadosServ.sendSuggest(userRequest);
      respose.then((userResp) {
        if (userResp.typeMsg == MessageInfo.errorMessage) {
          handleError(userResp.message, "Error", MessageInfo.errorMessage);
          return;
        }
        subjectCtrl.clear();
        bodyCtrl.clear();
        setState(() {
          isLoguin = false;
        });
        handleError(userResp.message, "Error", MessageInfo.infoMessage);
      }).catchError((error) {
        setState(() {
          isLoguin = false;
        });
        handleError(error.toString(), "Error", MessageInfo.errorMessage);
      });
      // respose.catchError((error) => handleError(error.toString(), "Login")
      // );
    } else {
      handleError('Necesitamos datos para enviar su sugerencia.', "Error",
          MessageInfo.errorMessage);
    }
  }

  handleError(String error, String title, int msgType) {
    Color bgColor = Colors.lightBlueAccent;
    if (msgType == MessageInfo.errorMessage) {
      bgColor = Colors.redAccent;
    } else if (msgType == MessageInfo.warnMessage) {
      bgColor = Colors.yellowAccent;
    }

    Flushbar(
      title: title,
      message: error,
      duration: const Duration(seconds: 10),
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: bgColor,
      messageColor: Colors.white,
      messageSize: 20.0,
    ).show(context);
  }

  _launchURL() async {
    var url = "https://drive.ssutarija.salud.bo/index.php/s/EbkwWmptQWErgmw";
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      handleError(
          "No se puede mostrar la página comuniquese con el administrador",
          "Manual de usuario",
          MessageInfo.errorMessage);
    }
  }
}
