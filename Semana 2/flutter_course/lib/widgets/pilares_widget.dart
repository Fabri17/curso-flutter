import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PilaresWidget extends StatelessWidget {
  const PilaresWidget({
    super.key,
    required this.name,
    this.description,
    required this.breathingStyle,
    required this.age,
    required this.imageUrl,
    required this.height,
  });

  final String name;
  final String? description;
  final String breathingStyle;
  final int age;
  final String imageUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //Navagacion Declarativa a otra pantalla
        context.push('/details');
      },
      child: Container(
        height: 100,
        margin: EdgeInsets.only(top: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Imagen
            Container(
              width: 100,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 8),
            //Textos...
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    breathingStyle.toUpperCase(),
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        color: Colors.grey,
                        letterSpacing: 1.5,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    description ?? "Sin descripción",
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(fontSize: 12),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      Text(
                        "Altura: ${height.toString()} m",
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Text(
                        "Edad: ${age.toString()} años",
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
