import 'package:flutter/material.dart';
import '../viewmodels/login_viewmodel.dart';
import '../viewmodels/registro_viewmodel.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginViewmodel loginViewModel = LoginViewmodel();
  final RegistroViewModel registroViewModel = RegistroViewModel();
  bool modoLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(modoLogin ? 'Login' : 'Cadastro')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            if (!modoLogin)
              TextField(
                controller: registroViewModel.nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  border: OutlineInputBorder(),
                ),
              ),
            if (!modoLogin) const SizedBox(height: 12),
            TextField(
              controller: modoLogin
                  ? loginViewModel.loginController
                  : registroViewModel.emailController,
              decoration: InputDecoration(
                labelText: modoLogin ? 'Login' : 'Email',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: modoLogin
                  ? loginViewModel.senhaController
                  : registroViewModel.senhaController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Senha',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (modoLogin) {
                    if (loginViewModel.validarLogin()) {
                      Navigator.pushReplacementNamed(
                        context,
                        '/dashboard',
                        arguments: 'Usuário',
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Login ou senha inválidos'),
                        ),
                      );
                    }
                  } else {
                    if (!registroViewModel.validarCampos()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Preencha todos os campos'),
                        ),
                      );
                      return;
                    }
                    Navigator.pushReplacementNamed(
                      context,
                      '/dashboard',
                      arguments: registroViewModel.nome,
                    );
                  }
                },
                child: Text(modoLogin ? 'Entrar' : 'Cadastrar'),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                setState(() {
                  modoLogin = !modoLogin;
                });
              },
              child: Text(
                modoLogin
                    ? 'Não tem conta? Cadastre-se'
                    : 'Já tem conta? Faça login',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
