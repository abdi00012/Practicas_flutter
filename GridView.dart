import 'package:flutter/material.dart';

class GridElementos extends StatelessWidget {
  const GridElementos({super.key});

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
          title: const Text('Cuadro loco de frutas perronas'),
          backgroundColor: const Color.fromARGB(255, 98, 122, 119),
        ), // AppBar
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            itemCount: frutas.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Seleccionaste ${frutas[index]}')),
                  );
                },

                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.teal.shade100,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      frutas[index],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ), // TextStyle
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ), // Scaffold
    ); // MaterialApp
  }
}
