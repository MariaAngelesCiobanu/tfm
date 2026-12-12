
import 'package:flutter/material.dart';

import 'pages/home_page.dart';
import 'pages/burger_detail_page.dart';

void main() {
  runApp(const KeferaApp());
}

class KeferaApp extends StatelessWidget {
  const KeferaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kefera',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF080706),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD6AD55),
          brightness: Brightness.dark,
        ),
      ),
      routes: {
        '/detalle': (context) {
          final id =
              ModalRoute.of(context)!.settings.arguments as int;

          return BurgerDetailPage(idProducto: id);
        },
      },
      home: const HomePage(),
    );
  }
}
