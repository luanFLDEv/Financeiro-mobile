import 'package:flutter/material.dart';

class LoginViewmodel extends ChangeNotifier {
  TextEditingController loginController = TextEditingController();
  TextEditingController senhaController = TextEditingController();
  bool validarLogin() {
    if (loginController.text == 'admin' && senhaController.text == '1234') {
      return true; // Login válido
    }
    return false; // Login inválido
  }
}
