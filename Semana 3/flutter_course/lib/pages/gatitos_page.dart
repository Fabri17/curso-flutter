import 'package:flutter/material.dart';
import 'package:flutter_course/utils/services/gatito_api_service.dart';

class GatitosPage extends StatelessWidget {
  const GatitosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gatitos Bellos")),
      body: FutureBuilder(
        future: GatitoApiService().getGatitos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
              ),
              itemCount: snapshot.data?.length ?? 0,
              itemBuilder: (context, index) {
                final gatito = snapshot.data![index];
                print(gatito.imageUrl);
                return Container(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.network(gatito.imageUrl),
                  width: 100,
                  height: 100,
                  color: Colors.red,
                );
              },
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
