import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/registro_screen.dart';
import 'screens/guardar_screen.dart';
import 'screens/leer_screen.dart';
import 'screens/detalles_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://ypjfvhlzzcxnxkgdcvkz.supabase.co',
    publishableKey: 'sb_publishable_Ah2owHLicANoIzE9sihYog_-Z06V38C',
  );

  runApp(const AppFire());
}

//SUPABASE
final supabase = Supabase.instance.client;
/////////////////////////////
///
///

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      initialRoute: "/",
      routes: {
        "/": (context) => WelcomeScreen(),
        "/login": (context) => LoginScreen(),
        "/registro": (context) => RegistroScreen(),
        "/guardar": (context) => GuardarScreen(),
        "/leer": (context) => LeerScreen(),
        "/detalles": (context) => DetallesScreen(),
      },
    ); // MaterialApp
  }
}
