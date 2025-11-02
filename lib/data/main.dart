import 'package:bases_app_api/data/pages/home_page.dart';
import 'package:bases_app_api/pages/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(
          child: HomePage(),
        ),
      ),
    );
  }
}

