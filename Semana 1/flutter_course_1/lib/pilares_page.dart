import 'package:flutter/material.dart';
import 'package:flutter_course_1/constantes.dart';
import 'package:flutter_course_1/widgets/pilares_widget.dart';

class PilaresPage extends StatelessWidget {
  const PilaresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pilares")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: Constantes().pilares.length,
          itemBuilder: (context, index) {
            return PilaresWidget(
              name: Constantes().pilares[index]["Nombre"],
              description: Constantes().pilares[index]["Descripcion"],
              breathingStyle: Constantes().pilares[index]["Respiracion"],
              age: Constantes().pilares[index]["Edad"],
              imageUrl: Constantes().pilares[index]["Imagen"],
              height: Constantes().pilares[index]["Altura"],
            );
          },
        ),
      ),
    );
  }
}
