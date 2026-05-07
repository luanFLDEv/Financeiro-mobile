import 'package:flutter/material.dart';
import 'views/login_view.dart';
import 'views/dashboard_view.dart';
import 'views/resultados_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finanças Pessoais',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(builder: (context) => const LoginView());
        }
        if (settings.name == '/dashboard') {
          final args = settings.arguments as String?;
          return MaterialPageRoute(
            builder: (context) => DashboardView(nomeUsuario: args ?? 'Usuário'),
          );
        }
        if (settings.name == '/resultados') {
          final args = settings.arguments as dynamic;
          return MaterialPageRoute(
            builder: (context) => ResultadosView(viewmodel: args),
          );
        }
        return null;
      },
    );
  }
}
