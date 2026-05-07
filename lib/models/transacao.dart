import 'categoria.dart';

class Transacao {
  String tipo;
  double valor;
  String descricao;
  Categoria categoria;
  DateTime data;

  Transacao(this.tipo, this.valor, this.descricao, this.categoria, this.data);
}
