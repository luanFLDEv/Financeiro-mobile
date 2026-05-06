import 'package:flutter/material.dart';
import 'dashboard_view.dart';
import '../viewmodels/login_viewmodel.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginViewmodel viewmodel = LoginViewmodel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Column(
        children: [
          widgetTextField(viewmodel),
          widgetSenha(viewmodel),
          ElevatedButton(
            onPressed: () {
              if (viewmodel.validarLogin()) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardView(),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Login ou senha inválidos')),
                );
              }
            },
            child: const Text('Entrar'),
          ),
        ],
      ),
    );
  }
}

widgetTextField(LoginViewmodel viewmodel) {
  return TextField(
    controller: viewmodel.loginController,
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      labelText: 'Login',
    ),
  );
}

widgetSenha(LoginViewmodel viewmodel) {
  return TextField(
    controller: viewmodel.senhaController,
    obscureText: true,
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      labelText: 'Senha',
    ),
  );
}
