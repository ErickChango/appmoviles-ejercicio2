import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(width: 300, child: formulario(context))),
    ); // Scaffold
  }

  Widget formulario(context) {
    TextEditingController correo      = TextEditingController();
    TextEditingController contrasenia = TextEditingController();
    TextEditingController nick        = TextEditingController();
    TextEditingController edad        = TextEditingController();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(controller: correo,      decoration: const InputDecoration(labelText: "Correo")),
        TextField(controller: contrasenia, obscureText: true, decoration: const InputDecoration(labelText: "Contraseña")),
        TextField(controller: nick,        decoration: const InputDecoration(labelText: "Nick")),
        TextField(controller: edad,        keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Edad")),
        FilledButton.icon(
          onPressed: () => registro(context, correo, contrasenia),
          label: Text("Registro"),
          icon: Image.asset("assets/icons/registro.png", width: 30),
        ), // FilledButton.icon
      ],
    ); // Column
  }

  Future<void> registro(context, correo, contrasenia) async {
    try {
      final AuthResponse res = await Supabase.instance.client.auth.signUp(
        email: correo.text,
        password: contrasenia.text,
      );

      final Session? _ = res.session;

      Navigator.pushNamed(context, "/login");
    } on AuthException catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Error"),
          content: Text(e.message),
        ),
      );
    }
  }
}
