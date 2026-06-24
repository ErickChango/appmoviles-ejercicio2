import 'package:flutter_aplicacion_13/main.dart';
import 'package:flutter/material.dart';

class LeerScreen extends StatelessWidget {
  const LeerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Autos")),
      body: lista(),
    );
  }
}

Future<List<dynamic>> leerSupa() async {
  final data = await supabase
      .from('autos')
      .select();

  return data;
}

Widget lista() {
  return FutureBuilder(future: leerSupa(), builder: (context, snapshot) {

    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    }

    if (snapshot.hasData) {
      final data = snapshot.data!;

      return ListView.builder(itemCount: data.length, itemBuilder: (context, index) {
        final auto = data[index];

        return ListTile(
          title: Text(auto['placa']),
          subtitle: Text("${auto['marca']} — \$${auto['precio']}"),
          trailing: IconButton(
            icon: Icon(Icons.delete),
            onPressed: () => eliminar(auto['placa']),
          ),
        ); // ListTile

      },); // ListView.builder

    } else {
      return Text("no hay datos");
    }
  });
}

Future<void> eliminar(dynamic placa) async {
  await supabase
      .from('autos')
      .delete()
      .eq('placa', placa);
}
