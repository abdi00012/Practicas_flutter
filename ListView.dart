import 'package:flutter/material.dart';

class ListaElementos extends StatelessWidget {
  const ListaElementos({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> frutas = [
      'Manzana',
      'Banana',
      'Naranja',
      'Mango',
      'Pera',
      'Uva',
      'Piña',
      'Cereza',
      'Fresa',
      'Melón',
      'Kiwi',
      'Papaya',
      'Coco',
      'Durazno',
      'Mandarina',
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Lista de frutas perronas'),
          backgroundColor: Colors.teal,
        ), // AppBar
        body: (ListView.builder(
          itemCount: frutas.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: const Icon(Icons.local_grocery_store),
              title: Text('frutas numero ${index + 1}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Seleccionaste ${frutas[index]}'),
                    // duration: const Duration(seconds: 1),
                  ),
                );
              },
            );
          },
        )), // Center
      ), // Scaffold
    ); // MaterialApp
  }
}
