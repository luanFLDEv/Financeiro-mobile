import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/transacao.dart';

class DashboardViewModel extends ChangeNotifier {
  List<Transacao> transacoes = [];

  void adicionarTransacao(Transacao transacao) {
    transacoes.add(transacao);
    notifyListeners();
  }

  double totalReceitas() {
    double total = 0;
    for (var transacao in transacoes) {
      if (transacao.tipo == "receita") {
        total += transacao.valor;
      }
    }
    return total;
  }

  double totalDespesas() {
    double total = 0;
    for (var transacao in transacoes) {
      if (transacao.tipo == "despesa") {
        total += transacao.valor;
      }
    }
    return total;
  }

  double saldo() {
    return totalReceitas() - totalDespesas();
  }
}
