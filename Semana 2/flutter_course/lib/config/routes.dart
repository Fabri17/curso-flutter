import 'package:flutter_course/pilares_details.dart';
import 'package:flutter_course/pilares_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => PilaresPage()),
    GoRoute(
      path: '/details',
      builder: (context, state) => PilaresDetailsPage(),
    ),
    GoRoute(path: '/pilares', builder: (context, state) => PilaresPage()),
    GoRoute(
      path: '/gatitos',
      builder: (context, state) => PilaresDetailsPage(),
    ),
  ],
);
