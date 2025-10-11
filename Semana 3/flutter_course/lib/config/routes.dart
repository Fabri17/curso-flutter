import 'package:flutter_course/pages/animations_details.dart';
import 'package:flutter_course/pages/gatitos_page.dart';
import 'package:flutter_course/pages/home_page.dart';
import 'package:flutter_course/pages/perritos_page.dart';
import 'package:flutter_course/pages/pilares_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomePage()),
    GoRoute(
      path: '/details',
      builder: (context, state) => PilaresDetailsPage(),
    ),
    GoRoute(path: '/pilares', builder: (context, state) => PilaresPage()),
    GoRoute(path: '/gatitos', builder: (context, state) => GatitosPage()),
    GoRoute(path: '/perritos', builder: (context, state) => PerritosPage()),
  ],
);
