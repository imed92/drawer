import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/second_page.dart';
import 'pages/third_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Drawer Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      // Définition de la route principale
      initialRoute: '/',
      // Définition des autres routes
      routes: {
        '/': (_) => const MyHomePage(),
        '/second': (_) => const SecondPage(),
        '/third': (_) => const ThirdPage(),
      },
    );
  }
}
