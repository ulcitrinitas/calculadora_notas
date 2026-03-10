import 'package:flutter/material.dart';

import "globals.dart";

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        )
      ),

      // Rotas nomeadas - centralixa a navegação em um só lugar
      initialRoute: "/",
      routes: {
        "/": (ctx) => const TelaDados(),
        "/notas": (ctx) => const TelaNotas(),
        "/resultado": (ctx) => const TelaResultado()
      },
    );
  }
}
