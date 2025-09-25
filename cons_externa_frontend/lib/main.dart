import 'package:consulta_externa/sissub/sina/login/view/login_v.dart';
import 'package:consulta_externa/sissub/sina/providers/auth_service.dart';
import 'package:consulta_externa/sissub/sina/venta_servicio/view/venta_servicio_editor_v.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:sissub_commons/sissub/common/tokens/route_tks.dart';
import 'package:flutter/material.dart';
import 'sissub/sina/consulta_externa/view/historia_clinica_v.dart';
import 'sissub/sina/view/login/login_v.dart';

void main() async {
  // add this, and it should be the first line in main method
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => AuthService()),
    ], child: const MyApp()),
  );
}

String _getEnvironment() {
  if (kDebugMode) {
    return 'dev';
  } else if (const bool.fromEnvironment('dart.vm.product')) {
    return 'prod';
  } else {
    return 'staging'; // Or any other default environment
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        restorationScopeId: 'cons_externa_frontend',
        title: "Historia Clinica-Sina",
        //theme: CustomThemeLocal.theme1,
        home: Consumer<AuthService>(builder: (context, auth, child) {
          return auth.isAuthenticated
              ? const MyHistoriaClinica()
              : (const LoginPage());
        }),
        routes: {
          RouteTks.agendaReservasGral: (context) =>
              const VentaServicioEditorV(),
          RouteTks.login: (context) => const MyLogin(),
          RouteTks.home: (context) => const MyHistoriaClinica()
        });
  }

  @override
  void initState() {
    super.initState();
  }
}
