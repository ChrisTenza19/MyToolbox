import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Acerca de")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage("assets/tu_foto.jpg"),
            ),
            SizedBox(height: 20),
            Text("Christopher Pérez"),
            Text("Desarrollo de Software - ITLA"),
            Text("Correo: chrisperez1906@gmail.com"),
            Text("Tel: 849-370-0679"),
          ],
        ),
      ),
    );
  }
}
