import 'package:flutter/material.dart';

class Listtile extends StatelessWidget {
  const Listtile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(title: const Text('Ejemplo de ListTile')), // AppBar
        body: ListView(
          children: const [
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Informaticonfig'),
              subtitle: Text('Canal de Youtube'),
              trailing: Icon(Icons.arrow_forward_ios),
            ), // ListTile
            ListTile(
              leading: Icon(Icons.email),
              title: Text('Correo'),
              subtitle: Text('informaticonfig@gmail.com'),
            ), // ListTile
          ],
        ), // ListView
      ), // Scaffold
    ); // MaterialApp
  }
}
