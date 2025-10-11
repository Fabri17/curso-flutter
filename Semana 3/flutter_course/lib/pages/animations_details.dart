import 'package:flutter/material.dart';
import 'package:flutter_course/animations/animation_box.dart';
import 'package:flutter_course/constants/colors.dart';

class PilaresDetailsPage extends StatefulWidget {
  const PilaresDetailsPage({super.key});

  @override
  State<PilaresDetailsPage> createState() => _PilaresDetailsPageState();
}

class _PilaresDetailsPageState extends State<PilaresDetailsPage> {
  bool _isAnimated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animaciones"),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isAnimated = !_isAnimated;
              });
            },
            icon: Icon(Icons.play_circle_fill),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              AnimationBox(),
              AnimatedContainer(
                duration: Duration(milliseconds: 250),
                color: _isAnimated ? AppColors.primary : AppColors.secondary,
                width: double.infinity,
                height: _isAnimated ? 400 : 200,
              ),
              AnimatedOpacity(
                duration: Duration(milliseconds: 250),
                opacity: _isAnimated ? 0.0 : 1.0,
                child: Container(
                  color: AppColors.secondary,
                  width: double.infinity,
                  height: 200,
                ),
              ),
              AnimatedAlign(
                duration: Duration(milliseconds: 250),
                alignment: _isAnimated
                    ? Alignment.topRight
                    : Alignment.centerLeft,
                child: Container(
                  color: AppColors.backgroundColor,
                  width: 100,
                  height: 100,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
