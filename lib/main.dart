import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const EasySmokesApp());
}

class EasySmokesApp extends StatelessWidget {
  const EasySmokesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Easy Smokes',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F111A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F111A),
          elevation: 0,
        ),
      ),
      home: const HomePage(),
    );
  }
}
