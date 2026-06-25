import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPrincipal(),
    );
  }
}
class PantallaPrincipal extends StatefulWidget { const PantallaPrincipal({super.key});
  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}
class _PantallaPrincipalState extends State<PantallaPrincipal> {
  final controller = TextEditingController();
  List<String> lista = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Tareas"),
      ),
      body: Padding( padding: const EdgeInsets.all(10), child: Column( children: [ TextField( controller: controller, decoration: const InputDecoration( labelText: "Ingrese una tarea",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  setState(() {
                    lista.add(controller.text);
                  });
                  controller.clear();
                }
              },
              child: const Text("Agregar"),
            ),
            const SizedBox(height: 10), Expanded( child: ListView.builder( itemCount: lista.length, itemBuilder: (context, index) {
                  return ListTile( title: Text(lista[index]), trailing: IconButton( icon: const Icon(Icons.delete), onPressed: () { setState(() { lista.removeAt(index);
                        });
                      },

                    ),

                  );

                },

              ),

            ),

          ],

        ),

      ),

    );

  }

}