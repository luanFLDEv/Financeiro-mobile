import 'package:flutter/material.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import '../models/transacao.dart';
import '../models/categoria.dart';

class DashboardView extends StatefulWidget {
  final String nomeUsuario;
  const DashboardView({super.key, this.nomeUsuario = 'Usuário'});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final DashboardViewModel viewmodel = DashboardViewModel();
  int paginaAtual = 0;
  final int itensPorPagina = 5;

  @override
  Widget build(BuildContext context) {
    final transacoes = viewmodel.transacoes;

    int inicio = paginaAtual * itensPorPagina;
    int fim = inicio + itensPorPagina;

    final listaPaginada = transacoes.sublist(
      inicio,
      fim > transacoes.length ? transacoes.length : fim,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/'),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // 👋 Saudação
          Text(
            "Olá, ${widget.nomeUsuario} 👋",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // 💰 Resumo Financeiro
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "Saldo Atual",
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    Text(
                      "R\$ ${viewmodel.saldo().toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildSummaryItem(
                          "Receitas",
                          viewmodel.totalReceitas(),
                          Colors.green,
                        ),
                        _buildSummaryItem(
                          "Despesas",
                          viewmodel.totalDespesas(),
                          Colors.red,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Histórico Recente",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // 📋 Lista
          Expanded(
            child: transacoes.isEmpty
                ? const Center(child: Text("Nenhuma transação registrada"))
                : ListView.builder(
                    itemCount: listaPaginada.length,
                    itemBuilder: (context, index) {
                      final t = listaPaginada[index];

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: t.tipo == "receita"
                              ? Colors.green.withOpacity(0.1)
                              : Colors.red.withOpacity(0.1),
                          child: Icon(
                            t.tipo == "receita"
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            color:
                                t.tipo == "receita" ? Colors.green : Colors.red,
                          ),
                        ),
                        title: Text(t.descricao),
                        subtitle: Text(
                          "${t.categoria.name} - ${t.data.day}/${t.data.month}/${t.data.year}",
                        ),
                        trailing: Text(
                          "R\$ ${t.valor.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color:
                                t.tipo == "receita" ? Colors.green : Colors.red,
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // 🔽 CONTROLES (setas + botão)
          if (transacoes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: paginaAtual > 0
                        ? () {
                            setState(() {
                              paginaAtual--;
                            });
                          }
                        : null,
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/resultados',
                        arguments: viewmodel,
                      );
                    },
                    icon: const Icon(Icons.bar_chart),
                    label: const Text("Ver Análise"),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: fim < transacoes.length
                        ? () {
                            setState(() {
                              paginaAtual++;
                            });
                          }
                        : null,
                  ),
                ],
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _abrirModalAdicionar();
        },
        tooltip: 'Adicionar Transação',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryItem(String label, double value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        Text(
          "R\$ ${value.toStringAsFixed(2)}",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  void _abrirModalAdicionar() {
    final descricaoController = TextEditingController();
    final valorController = TextEditingController();

    String tipo = "receita";
    Categoria categoriaSelecionada = Categoria.outros;
    DateTime dataSelecionada = DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: const Text("Nova Transação"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: descricaoController,
                      decoration: const InputDecoration(
                        labelText: "Descrição",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: valorController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: "Valor (R\$)",
                        border: OutlineInputBorder(),
                        prefixText: "R\$ ",
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: tipo,
                      decoration: const InputDecoration(
                        labelText: "Tipo",
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "receita",
                          child: Text("💰 Receita"),
                        ),
                        DropdownMenuItem(
                          value: "despesa",
                          child: Text("💸 Despesa"),
                        ),
                      ],
                      onChanged: (value) => setModalState(() => tipo = value!),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<Categoria>(
                      value: categoriaSelecionada,
                      decoration: const InputDecoration(
                        labelText: "Categoria",
                        border: OutlineInputBorder(),
                      ),
                      items: Categoria.values.map((cat) {
                        return DropdownMenuItem(
                          value: cat,
                          child: Text(
                            cat.name[0].toUpperCase() + cat.name.substring(1),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) =>
                          setModalState(() => categoriaSelecionada = value!),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          "${dataSelecionada.day}/${dataSelecionada.month}/${dataSelecionada.year}",
                        ),
                        const Spacer(),
                        TextButton(
                          child: const Text("Alterar"),
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: dataSelecionada,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null)
                              setModalState(() => dataSelecionada = picked);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancelar"),
                ),
                ElevatedButton(
                  onPressed: () {
                    final valor = double.tryParse(
                      valorController.text.replaceAll(',', '.'),
                    );
                    if (valor == null || valor <= 0) return;
                    if (descricaoController.text.isEmpty) return;

                    viewmodel.adicionarTransacao(
                      Transacao(
                        tipo,
                        valor,
                        descricaoController.text,
                        categoriaSelecionada,
                        dataSelecionada,
                      ),
                    );

                    setState(() {});
                    Navigator.pop(context);
                  },
                  child: const Text("Adicionar"),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
