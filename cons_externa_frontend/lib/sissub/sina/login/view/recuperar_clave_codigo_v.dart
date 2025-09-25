import 'dart:async';
import 'package:sissub_commons/sissub/common/model/message/message_string_m.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:another_flushbar/flushbar.dart';
import '../../common/shared/user_change_pwd_save_m.dart';
import '../../service/login_services.dart';
import '../../shared/loading.dart';
import 'login_v.dart';

class Todo {
  String title;
  String description;

  Todo(this.title, this.description);
}

class RecuperarClaveCodigoPage extends StatefulWidget {
  const RecuperarClaveCodigoPage({required this.msg, Key? key})
      : super(key: key);

  final Todo msg;
  @override
  _RecuperarClavePageState createState() => _RecuperarClavePageState();
}

class _RecuperarClavePageState extends State<RecuperarClaveCodigoPage> {
  final codigoRescueCtrl = TextEditingController();
  final password = TextEditingController();
  final fechaTextEditin = TextEditingController();
  final clave = TextEditingController();
  final repiteclave = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isOscureTextPassword = true;
  bool isOscureTextRepitePassword = true;
  DateTime fechaSelected = DateTime.now();

  late UserChangePwdSaveRequest userRequest;
  late LoginServices logService;

  String dateStr = "";

  bool isLoguin = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    logService = LoginServices();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recuperación de contraseña'),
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
                  children: <Widget>[_images(), _titulo(), _formUsuer(context)],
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
    DateTime lastDate = DateTime.now();
    DateTime initialDate =
        DateTime(lastDate.year - 200, lastDate.month, lastDate.day);
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(2.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                widget.msg.description,
                textAlign: TextAlign.center,
                softWrap: false,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14),
              ),
              TextFormField(
                controller: codigoRescueCtrl,
                autofocus: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Código';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  icon: Icon(Icons.code),
                  hintText: 'Código de recuperación',
                  labelText: 'Código de recuperación *',
                ),
              ),
              TextFormField(
                controller: clave,
                autofocus: false,
                obscureText: isOscureTextPassword,
                validator: (value) =>
                    value!.isEmpty ? "Introduzca la clave" : null,
                onSaved: (value) => clave.text = value!,
                decoration: InputDecoration(
                    icon: const Icon(Icons.lock),
                    hintText: 'Entroduzca la Clave',
                    labelText: 'Clave*',
                    suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isOscureTextPassword = !isOscureTextPassword;
                          });
                        },
                        icon: Icon(isOscureTextPassword
                            ? Icons.visibility_off
                            : Icons.visibility))),
              ),
              TextFormField(
                controller: repiteclave,
                autofocus: false,
                obscureText: isOscureTextRepitePassword,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Introduzca la clave";
                  }
                  if (value != clave.text) {
                    return "Las contraseñas son diferentes.";
                  }
                  return null;
                },
                onSaved: (value) => repiteclave.text = value!,
                decoration: InputDecoration(
                    icon: const Icon(Icons.lock),
                    hintText: 'Repita su clave',
                    labelText: 'Repita su clave*',
                    suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isOscureTextRepitePassword =
                                !isOscureTextRepitePassword;
                          });
                        },
                        icon: Icon(isOscureTextRepitePassword
                            ? Icons.visibility_off
                            : Icons.visibility))),
              ),
              const SizedBox(
                height: 8.0,
              ),
              changePassBtn(context),
              loginGoL(context),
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

  changePassBtn(BuildContext context) {
    return ElevatedButton(
      style: raisedButtonStyle,
      onPressed: () {
        changePassword(context);
      },
      child: const Text(
        'Ingresar',
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.0),
      ),
    );
  }

  loginGoL(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        const Text("Recordaste tu contraseña?"),
        TextButton(
          child: const Text("Login",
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

  changePassword(BuildContext context) {
    final form = formKey.currentState;
    if (form!.validate()) {
      setState(() {
        isLoguin = true;
      });
      userRequest = UserChangePwdSaveRequest(
          changeCode: codigoRescueCtrl.text,
          password: clave.text,
          passwordRep: repiteclave.text);

      final Future<MessageStringM> respose =
          logService.recuperarContrasenia(userRequest);
      respose.then((userResp) {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const LoginPage()));
      }).catchError((error) {
        setState(() {
          isLoguin = false;
        });
        handleError(error.toString(), "Login");
      });
      // respose.catchError((error) => handleError(error.toString(), "Login")
      // );
    } else {
      handleError('Necesitamos usuario y clave', "Login");
    }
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
