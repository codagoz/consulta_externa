import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:sissub_commons/sissub/common/utils/date_format_converter.dart';
import '../../common/shared/register_model.dart';
import '../../service/login_services.dart';

class Register extends StatefulWidget {
  const Register({Key? key}) : super(key: key);

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  Duration get loginTime => Duration(milliseconds: timeDilation.ceil() * 2250);

  DateTime fechaSelected = DateTime.now();

  final formKey = GlobalKey<FormState>();
  final fecha = TextEditingController();
  final documento = TextEditingController();
  final matricula = TextEditingController();
  final celular = TextEditingController();
  final clave = TextEditingController();
  final repiteclave = TextEditingController();

  bool isOscureTextPassword = true;
  bool isOscureTextRepitePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Registro"),
        ),
        body: _body());
  }

  _body() {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextFormField(
                controller: fecha,
                keyboardType: TextInputType.datetime,
                decoration: const InputDecoration(
                  icon: Icon(Icons.date_range),
                  hintText: 'Fecha de nacimiento',
                  labelText: 'Fecha de nacimiento *',
                ),
                autofocus: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Seleccione una fecha de nacimiento';
                  }
                  return null;
                },
                onTap: () async {
                  // DateTime? date = DateTime(1900);
                  FocusScope.of(context).requestFocus(FocusNode());

                  showDatePicker(
                          context: context,
                          initialDate: fechaSelected,
                          firstDate: DateTime(1930),
                          lastDate: DateTime.now())
                      .then((date) {
                    if (date != null) {
                      setState(() {
                        fechaSelected = date;
                        fecha.text =
                            DateFormaConverter.formatDateToStringDDMMYYYY(
                                fechaSelected);
                        //String hora = DateFormat('kk:mm:a').format(fechaAtencion);
                      });
                    }
                  });
                },
              ),
              TextFormField(
                controller: documento,
                autofocus: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Introduzca el documento';
                  }
                  return null;
                },
                onSaved: (value) => documento.text = value!,
                decoration: const InputDecoration(
                  icon: Icon(Icons.document_scanner),
                  hintText: 'Documento',
                  labelText: 'Documento *',
                ),
              ),
              TextFormField(
                controller: matricula,
                autofocus: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Introduzca su matricula';
                  }
                  return null;
                },
                onSaved: (value) => matricula.text = value!,
                decoration: const InputDecoration(
                  icon: Icon(Icons.account_box),
                  hintText: 'Introduzca su matricula',
                  labelText: 'Matricula *',
                ),
              ),
              TextFormField(
                controller: celular,
                autofocus: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Introduzca el Celular';
                  }
                  return null;
                },
                onSaved: (value) => celular.text = value!,
                decoration: const InputDecoration(
                  icon: Icon(Icons.phone_android),
                  hintText: 'Introduzca el celular',
                  labelText: 'Celular *',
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
                validator: (value) =>
                    value!.isEmpty ? "Introduzca la clave" : null,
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
              btnLogin(context),
              forgotLabel(context)
            ],
          ),
        ),
      ),
    );
  }

  forgotLabel(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        const Text("Ya está registrado?"),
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

  final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.black87,
    backgroundColor: Colors.red[800],
    minimumSize: const Size(600, 30),
    padding: const EdgeInsets.symmetric(horizontal: 5),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
  );

  btnLogin(BuildContext context) {
    return ElevatedButton(
      style: raisedButtonStyle,
      onPressed: () {
        registrarUsuario(context);
      },
      child: const Text(
        'Registrarse',
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.0),
      ),
    );
  }

  void registrarUsuario(BuildContext context) {
    LoginServices serv = LoginServices();
    final form = formKey.currentState;

    if (form!.validate()) {
      RegisterModel registroUsuario = RegisterModel(
          docIdentidad: documento.text,
          matricula: matricula.text,
          celuar: celular.text,
          fechaNac: fechaSelected.toString(),
          password: clave.text,
          rePassword: repiteclave.text);

      final Future<String> respose = serv.registrarUsuario(registroUsuario);
      respose.then((userResp) {
        Navigator.of(context)
            .pushNamedAndRemoveUntil('/login', (Route<dynamic> route) => false);
      }).catchError((error) {
        handleError(error.toString(), "Login");
      });
      respose.catchError((error) => handleError(error.toString(), "Login"));
    } else {
      handleError('todos los datos son necesarios', "Registrarse");
    }
  }

  handleError(String error, String title) {
    Flushbar(
      title: title,
      message: error,
      duration: const Duration(seconds: 3),
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: Colors.redAccent,
      messageColor: Colors.white,
      messageSize: 20.0,
    ).show(context);
  }
}
