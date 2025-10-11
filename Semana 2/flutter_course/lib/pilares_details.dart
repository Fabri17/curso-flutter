import 'package:flutter/material.dart';

class PilaresDetailsPage extends StatefulWidget {
  const PilaresDetailsPage({super.key});

  @override
  State<PilaresDetailsPage> createState() => _PilaresDetailsPageState();
}

class _PilaresDetailsPageState extends State<PilaresDetailsPage> {
  List<String> _item = ["Samuel", "Oscar", "Dr. Delgado", "Wendy"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Estudiantes"),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _item.add("Dulce");
              });
            },
            icon: Icon(Icons.plus_one),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _item.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(_item[index]),
            leading: IconButton(
              onPressed: () {
                _item.removeAt(index);

                setState(() {});
              },
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
    );
  }
}
