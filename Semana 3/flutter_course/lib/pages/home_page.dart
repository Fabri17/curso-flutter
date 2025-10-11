import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bienvenido/a a mi App",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                "Esta app la creamos en el curso flutter.",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () => context.push("/pilares"),
                    child: const Text("Pilares"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => context.push("/gatitos"),
                    child: const Text("Gatitos"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => context.push("/perritos"),
                    child: const Text("Perritos"),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                "Hecho con amor por: Miguel, Dulce, Eduardo y Oscar",
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
