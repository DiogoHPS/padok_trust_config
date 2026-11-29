import 'package:flutter/material.dart';
import 'package:padok_trust_config/telas/code_finder/code_finder.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CodeFinder(),
    );
  }
}