import 'package:flutter/material.dart';

void main() => runApp(const AppElectronicos());

class AppElectronicos extends StatelessWidget {
  const AppElectronicos({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Electronicos",
      home: Celulares(),
    );
  }
} // fin clase AppElectronicos

class Celulares extends StatelessWidget {
  const Celulares({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Electronico Electro 6J',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
        leading: const Icon(
          Icons.camera_alt,
          color: Colors.white,
        ),
        actions: const [
          Icon(Icons.flash_on, color: Colors.red),
          SizedBox(width: 10),
          Icon(Icons.phone_android, color: Color.fromARGB(255, 55, 75, 75)),
          SizedBox(width: 15),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20.0),
        itemCount: 4, // Definimos los 4 elementos
        itemBuilder: (context, index) {
          // Definimos los datos de cada elemento
          List<Map<String, dynamic>> items = [
            {'title': 'Celulares', 'icon': Icons.person, 'color': Colors.blueAccent},
            {'title': 'Audifonos', 'icon': Icons.chat_bubble, 'color': Colors.purpleAccent},
            {'title': 'Computadoras', 'icon': Icons.bar_chart, 'color': Colors.orangeAccent},
            {'title': 'Mouse', 'icon': Icons.shield, 'color': Colors.greenAccent},
          ];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              // Leading: Icono con fondo circular moderno
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: items[index]['color'].withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(items[index]['icon'], color: items[index]['color']),
              ),
              // Text: Título estilizado
              title: Text(
                items[index]['title'],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              // Trailing: Un botón de acción pequeño
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              // Funcionalidad: Feedback visual al presionar
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Abriendo ${items[index]['title']}...'),
                    backgroundColor: items[index]['color'],
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
} // fin clase Celulares