import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class PerritosPage extends StatefulWidget {
  const PerritosPage({super.key});

  @override
  State<PerritosPage> createState() => _PerritosPageState();
}

class _PerritosPageState extends State<PerritosPage> {
  final _dogNameController = TextEditingController();
  final _dogAgeController = TextEditingController();

  var box = Hive.box('perritosBox');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Agregar perrito",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _dogNameController,
              decoration: const InputDecoration(
                labelText: "Nombre del perrito",
              ),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dogAgeController,
              decoration: const InputDecoration(labelText: "Edad del perrito"),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => _saveDog(),
              child: const Text("Agregar"),
            ),
            const SizedBox(height: 32),
            Text("Perritos:", style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 16),

            FutureBuilder(
              future: box.get(""),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text("Error: ${snapshot.error}");
                } else {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: box.length,
                      itemBuilder: (context, index) {
                        var dog = box.getAt(index) as Map;
                        return ListTile(
                          title: Text(dog['name']),
                          subtitle: Text('Edad: ${dog['age']}'),
                        );
                      },
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _saveDog() async {
    try {
      final name = _dogNameController.text;
      final age = _dogAgeController.text;

      await box.add({'name': name, 'age': age});

      print('Dog saved: Name=$name, Age=$age');
      _dogNameController.clear();
      _dogAgeController.clear();

      setState(() {});
    } on Exception catch (e) {
      print('Error saving dog: $e');
    }
  }
}
