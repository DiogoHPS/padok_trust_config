import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// traz funcionalidades do flutter e de comunicações com o sistema

class CodeFinder extends StatefulWidget {
  //cria uma tela com estado (resultado, loading, erro)
  const CodeFinder({super.key});

  @override
  State<CodeFinder> createState() => _CodeFinderState();
}

class _CodeFinderState extends State<CodeFinder> {
  final _cepController = TextEditingController();

  @override
  void dispose() {
    _cepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 300,
          child: TextField(
            controller: _cepController,
            keyboardType: TextInputType.number,
            maxLength: 8,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: 'CEP',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ),
    );
  }
}