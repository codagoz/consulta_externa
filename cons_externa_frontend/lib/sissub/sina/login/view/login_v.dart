import 'dart:async';

import 'package:sissub_commons/sissub/common/shared/events/event_bus.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/shared/message_info_evt.dart';
import 'package:sissub_commons/sissub/common/view/base_v.dart';
import 'package:flutter/material.dart';
import '../../common/shared/user_model.dart';
import '../../desktop/main_page.dart';
import 'recuperar_clave_v.dart';
import 'register.dart';
import '../view_model/login_vm.dart';
import 'package:url_launcher/url_launcher_string.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends BaseV<LoginVM, LoginPage> {
  LoginPageState() : super(viewModel: LoginVM(), title: "Inicio");
  final userTec = TextEditingController(text: "me@me.com");
  final passTec = TextEditingController(text: "m3I/great");
  bool isOscureTextPassword = true;

  final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.black87,
    backgroundColor: Colors.red[800],
    minimumSize: const Size(600, 30),
    padding: const EdgeInsets.symmetric(horizontal: 5),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          //image: DecorationImage(image: AssetImage('logo.png'), fit: BoxFit.none),
          ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(),
            Container(
              padding: const EdgeInsets.only(left: 35, top: 130),
              child: Column(
                children: [
                  const Text(
                    'Bienvenido',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.lightBlue, fontSize: 33),
                  ),
                  SizedBox(
                      height: 300,
                      width: 300,
                      child: Image.asset('images/logo.png'))
                ],
              ),
            ),
            SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 35, right: 35),
                      child: Column(
                        children: [
                          TextField(
                            style: const TextStyle(color: Colors.black),
                            controller: userTec,
                            onSubmitted: (value) {
                              print(value);
                              // or do whatever you want when you are done editing
                              // call your method/print values etc
                              viewModel.login(userTec.text, passTec.text);
                            },
                            decoration: InputDecoration(
                                icon: const Icon(Icons.person),
                                fillColor: Colors.grey.shade100,
                                filled: true,
                                hintText: "Usuario"),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          TextField(
                            style: const TextStyle(),
                            controller: passTec,
                            obscureText: isOscureTextPassword,
                            onSubmitted: (value) {
                              print(value);
                              // or do whatever you want when you are done editing
                              // call your method/print values etc
                              viewModel.login(userTec.text, passTec.text);
                            },
                            decoration: InputDecoration(
                              icon: const Icon(Icons.lock),
                              fillColor: Colors.grey.shade100,
                              filled: true,
                              hintText: "Contraseña",
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isOscureTextPassword =
                                          !isOscureTextPassword;
                                    });
                                  },
                                  icon: Icon(isOscureTextPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility)),
                            ),
                          ),
                          const SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Spacer(),
                              TextButton.icon(
                                iconAlignment: IconAlignment.end,
                                label: const Text(
                                  'Entrar',
                                  style: TextStyle(
                                      color: Colors.redAccent,
                                      fontSize: 27,
                                      fontWeight: FontWeight.w700),
                                ),
                                icon: IconButton(
                                    color: Colors.redAccent,
                                    onPressed: () {
                                      viewModel.login(
                                          userTec.text, passTec.text);
                                    },
                                    icon: const Icon(
                                      Icons.arrow_forward,
                                    )),
                                onPressed: () {
                                  viewModel.login(userTec.text, passTec.text);
                                },
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const Register()));
                                },
                                style: const ButtonStyle(),
                                child: const Text(
                                  'Registrarse',
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: Colors.blue,
                                      fontSize: 18),
                                ),
                              ),
                              TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const RecuperarClavePage()));
                                  },
                                  child: const Text(
                                    'Recuperar mi clave',
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: Colors.blue,
                                      fontSize: 18,
                                    ),
                                  )),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void OnLogged(UserResponse userResponde) {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => const MainPage()));
  }

  @override
  void dispose() {
    // *** SOLUTION PART 2: Cancel the subscription ***
    _messageSubscription?.cancel();
    super.dispose();
  }

// Store the subscription to be able to cancel it later
  StreamSubscription? _messageSubscription;
  @override
  void registerListener() {
    super.registerListener();
    _messageSubscription = eventBus.on<MessageShowingEvt>().listen((event) {
      MessageInfo msgInfo = event.msgInfo;
      Color colBackg = Colors.lightBlue;
      if (msgInfo.msgType == MessageInfo.errorMessage) {
        colBackg = const Color.fromARGB(255, 250, 0, 0);
      } else if (msgInfo.msgType == MessageInfo.warnMessage) {
        colBackg = Colors.yellow.shade400;
      }
      final snackBar = SnackBar(
        content: Text(msgInfo.msg),
        backgroundColor: colBackg,
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Some code to undo the change.
          },
        ),
      );

      // Find the ScaffoldMessenger in the widget tree
      // and use it to show a SnackBar.
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    });
  }

  _launchURL() async {
    var url = "https://drive.ssutarija.salud.bo/index.php/s/EbkwWmptQWErgmw";
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      viewModel.showMessage(
          msgType: MessageInfo.errorMessage,
          msg:
              "No se puede mostrar la página comuniquese con el administrador");
    }
  }
}
