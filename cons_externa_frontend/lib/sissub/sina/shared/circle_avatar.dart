import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../token/LoginUrl.dart';
import 'dialog_future.dart';

class CircleAvatarWidget extends StatefulWidget {
  const CircleAvatarWidget({Key? key}) : super(key: key);

  @override
  State<CircleAvatarWidget> createState() => _CircleAvatarWidgetState();
}

class _CircleAvatarWidgetState extends State<CircleAvatarWidget> {
  DialogFuture dialogoMessage = DialogFuture();
  var usuarioId = "";
  String urls = "";
  @override
  void initState() {
    super.initState();
    _getUsuarioId();
  }

  //Loading counter value on start
  void _getUsuarioId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      usuarioId = prefs.getString('userId') ?? "";
      urls = LoginUrl.getMyAvatar + "/$usuarioId";
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        dialogoMessage
            .showMesage(context, "Salir del Sistema",
                "Está seguro que desea salir del Sistema")
            .then((value) {
          if (value == 'OK') {
            Navigator.of(context).pushNamedAndRemoveUntil(
                '/login', (Route<dynamic> route) => false);
          }
          // ignore: invalid_return_type_for_catch_error
        }).catchError((onError) => {});
      },
      onHover: (value) {
        setState(() {
          //isHovered = value;
        });
      },
      child: CircleAvatar(
        backgroundImage: NetworkImage(urls),
        foregroundColor: Colors.red,
      ),
    );
  }
}
