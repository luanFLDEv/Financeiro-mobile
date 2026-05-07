import 'package:flutter/material.dart';

class RegistroViewModel extends ChangeNotifier {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  bool validarCampos() {
    return nomeController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        senhaController.text.isNotEmpty;
  }

  String get nome => nomeController.text;

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }
}
