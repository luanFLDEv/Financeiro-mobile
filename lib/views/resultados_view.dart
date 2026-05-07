import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import '../models/transacao.dart';

class ResultadosView extends StatelessWidget {
  final DashboardViewModel viewmodel;

  const ResultadosView({super.key, required this.viewmodel});

  Map<String, double> _gastosPorCategoria() {
    Map<String, double> categorias = {};
    for (var t in viewmodel.transacoes) {
      if (t.tipo == "despesa") {
        categorias[t.categoria.name] =
            (categorias[t.categoria.name] ?? 0) + t.valor;
      }
    }
    return categorias;
  }

  @override
  Widget build(BuildContext context) {
    final categorias = _gastosPorCategoria();
    final total = categorias.values.fold(0.0, (a, b) => a + b);

    final cores = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
    ];

    final sections = categorias.entries.toList().asMap().entries.map((entry) {
      final i = entry.key;
      final cat = entry.value;
      final porcentagem = total > 0 ? (cat.value / total * 100) : 0.0;
      return PieChartSectionData(
        value: cat.value,
        title: '${porcentagem.toStringAsFixed(1)}%',
        color: cores[i % cores.length],
        radius: 80,
        titleStyle: const TextStyle(fontSize: 12, color: Colors.white),
      );
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Gastos por Categoria',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            categorias.isEmpty
                ? const Center(child: Text('Nenhuma despesa registrada'))
                : SizedBox(
                    height: 250,
                    child: PieChart(PieChartData(sections: sections)),
                  ),
            const SizedBox(height: 20),
            // Legenda
            ...categorias.entries.toList().asMap().entries.map((entry) {
              final i = entry.key;
              final cat = entry.value;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      color: cores[i % cores.length],
                    ),
                    const SizedBox(width: 8),
                    Text(cat.key),
                    const Spacer(),
                    Text('R\$ ${cat.value.toStringAsFixed(2)}'),
                  ],
                ),
              );
            }),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Receitas',
                  style: TextStyle(color: Colors.green),
                ),
                Text(
                  'R\$ ${viewmodel.totalReceitas().toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.green),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Despesas',
                  style: TextStyle(color: Colors.red),
                ),
                Text(
                  'R\$ ${viewmodel.totalDespesas().toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.red),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Saldo',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'R\$ ${viewmodel.saldo().toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
