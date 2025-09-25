import 'dart:async';
import 'package:another_flushbar/flushbar.dart';
import 'package:sissub_commons/sissub/common/model/message/message_string_m.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../common/shared/user_recovery_request_m.dart';
import '../../service/login_services.dart';
import '../../shared/loading.dart';
import 'recuperar_clave_codigo_v.dart';
import 'register.dart';

class RecuperarClavePage extends StatefulWidget {
  const RecuperarClavePage({Key? key}) : super(key: key);

  @override
  _RecuperarClavePageState createState() => _RecuperarClavePageState();
}

class _RecuperarClavePageState extends State<RecuperarClavePage> {
  final name = TextEditingController();
  final password = TextEditingController();
  final fechaTextEditin = TextEditingController();
  final formKey = GlobalKey<FormState>();
  DateTime fechaSelected = DateTime.now();

  late UserRecoveryRequestM userRequest;
  late LoginServices logService;

  String dateStr = "";

  bool isLoguin = false;

  bool isOscureTextPassword = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    logService = LoginServices();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Código de recuperación'),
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
        child: SingleChildScrollView(
            child: Column(children: [
          Card(
            margin: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[_images(), _titulo(), _formUsuer(context)],
            ),
          )
        ])),
      ),
    );
  }

  _webScreen(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 500,
        height: 800,
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
              child: Column(children: [
            Card(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[_images(), _titulo(), _formUsuer(context)],
                ),
              ),
            )
          ])),
        ),
      ),
    );
  }

  _images() {
    return const SizedBox(
      height: 100,
      child: Image(
        image: AssetImage('/assets/images/logo.png'),
      ),
    );
  }

  _titulo() {
    return const Center(
      child: SingleChildScrollView(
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
      ),
    );
  }

  _formUsuer(BuildContext context) {
    DateTime lastDate = DateTime.now();
    DateTime initialDate =
        DateTime(lastDate.year - 200, lastDate.month, lastDate.day);
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(2.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                TextFormField(
                  controller: name,
                  autofocus: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'CI/Usuario';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    icon: Icon(Icons.person),
                    hintText: 'Ci ó Usuario',
                    labelText: 'CI/usuario *',
                  ),
                ),
                TextField(
                  controller: fechaTextEditin,
                  decoration: const InputDecoration(
                      icon: Icon(Icons.date_range),
                      labelText: 'Fecha nacimiento'),
                  onTap: () {
                    showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: initialDate,
                            lastDate: lastDate)
                        .then((fechaSelected) {
                      if (fechaSelected != null) {
                        setState(() {
                          fechaSelected = fechaSelected;
                          dateStr =
                              DateFormat("dd/MM/yyyy").format(fechaSelected!);
                          fechaTextEditin.text = dateStr;
                        });
                      } else {
                        dateStr = "";
                        fechaTextEditin.text = dateStr;
                      }
                    });
                  },
                ),
                const SizedBox(
                  height: 8.0,
                ),
                recuperarBtn(context),
                loginGoL(context),
                const SizedBox(
                  height: 8.0,
                )
              ],
            ),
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

  loginGoL(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        const Text("Recordaste tu contraseña?"),
        TextButton(
          child: const Text("Inicio",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                  color: Colors.blue)),
          onPressed: () {
            Navigator.of(context).pushNamedAndRemoveUntil(
                '/login', (Route<dynamic> route) => false);
          },
        ),
      ],
    );
  }

  recuperarBtn(BuildContext context) {
    return ElevatedButton(
      style: raisedButtonStyle,
      onPressed: () {
        requesCode(context);
      },
      child: const Text(
        'Ir a recuperar',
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

  forgotLabel(BuildContext context) {
    return Row(
      children: <Widget>[
        TextButton(
          child: const Text("Olvido clave?",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                  color: Colors.blueAccent)),
          onPressed: () {
            //Navigator.pushReplacementNamed(context, '/misSepts');
          },
        ),
        const Spacer(),
        TextButton(
          child: const Text("Registrarse",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                  color: Colors.blue)),
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const Register()));
            //Navigator.pushReplacementNamed(context, '/register');
          },
        ),
      ],
    );
  }

  requesCode(BuildContext context) {
    final form = formKey.currentState;
    if (form!.validate()) {
      setState(() {
        isLoguin = true;
      });
      userRequest = UserRecoveryRequestM(
          userName: name.text, fechaNac: fechaTextEditin.text);

      final Future<MessageStringM> respose =
          logService.sendCodeCellphone(userRequest);
      respose.then((userResp) {
        handleMessage("Código de recuperación", userResp.message);
        setState(() {
          isLoguin = false;
        });

        //Vamos a la siguiente ventana.
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return RecuperarClaveCodigoPage(
              msg: Todo(
            'Todo',
            userResp.message + '',
          ));
        }));
      }).catchError((error) {
        setState(() {
          isLoguin = false;
        });
        handleError(error.toString(), "RecuperarClave");
      });
      // respose.catchError((error) => handleError(error.toString(), "Login")
      // );
    } else {
      handleError('Necesitamos usuario y clave', "Login");
    }
  }

  handleMessage(String title, String msg) {
    Flushbar(
      title: title,
      message: msg,
      duration: const Duration(seconds: 10),
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: Colors.blueAccent,
      messageColor: Colors.black,
      messageSize: 20.0,
    ).show(context);
  }

  handleError(String error, String title) {
    Flushbar(
      title: title,
      message: error,
      duration: const Duration(seconds: 10),
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: Colors.redAccent,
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
          "Manual de usuario");
    }
  }
}
