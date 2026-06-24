import 'package:flutter/material.dart';
import 'package:flutter_aplicacion_13/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(width: 300, child: formulario(context))),
    ); // Scaffold
  }

  Widget formulario(context) {
    TextEditingController correo      = TextEditingController();
    TextEditingController contrasenia = TextEditingController();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(controller: correo,      decoration: const InputDecoration(labelText: "Correo")),
        TextField(controller: contrasenia, obscureText: true, decoration: const InputDecoration(labelText: "Contraseña")),
        FilledButton.icon(
          onPressed: () => login(context, correo, contrasenia),
          label: Text("Login"),
          icon: Icon(Icons.login),
        ), // FilledButton.icon
      ],
    ); // Column
  }

  Future<void> login(context, correo, contrasenia) async {
    final AuthResponse res = await supabase.auth.signInWithPassword(
      email: correo.text,
      password: contrasenia.text,
    );

    final Session? session = res.session;
    final User?    user    = res.user;

    Navigator.pushNamed(context, "/guardar");
  }
}
