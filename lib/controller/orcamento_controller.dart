import 'package:flutter/material.dart';

class OrcamentoController extends ChangeNotifier {
  DateTime mesReferencia = DateTime.now();
  Map<String, double> orcamentosPorCategoria = {};
  List<Map<String, dynamic>> todasTransacoes = [];

  Map<String, double> gastosPorCategoria = {};
  Map<String, double> saldoPorCategoria = {};

  void definirOrcamento(String categoria, double valor) {
    orcamentosPorCategoria[categoria] = valor;
    calcularGastos();
    notifyListeners();
  }

  void alterarMesReferencia(DateTime novoMes) {
    mesReferencia = DateTime(novoMes.year, novoMes.month);
    calcularGastos();
    notifyListeners();
  }

  void carregarTransacoes(List<Map<String, dynamic>> transacoes) {
    todasTransacoes = transacoes;
    calcularGastos();
  }

  void calcularGastos() {
    gastosPorCategoria.clear();
    saldoPorCategoria.clear();

    for (var transacao in todasTransacoes) {
      final data = transacao['data'] as DateTime;
      final tipo = transacao['tipo'] as String;
      final categoria = transacao['categoria'] as String;
      final valor = transacao['valor'] as double;

      final mesmoMes = data.month == mesReferencia.month && data.year == mesReferencia.year;

      if (tipo == 'Despesa' && mesmoMes) {
        gastosPorCategoria[categoria] = (gastosPorCategoria[categoria] ?? 0) + valor;
      }
    }

    for (var categoria in orcamentosPorCategoria.keys) {
      final limite = orcamentosPorCategoria[categoria]!;
      final gasto = gastosPorCategoria[categoria] ?? 0;
      saldoPorCategoria[categoria] = limite - gasto;
    }
    notifyListeners();
  }

  bool estourouOrcamento(String categoria) {
    final saldo = saldoPorCategoria[categoria] ?? 0;
    return saldo < 0;
  }

  double getGasto(String categoria) => gastosPorCategoria[categoria] ?? 0;
  double getLimite(String categoria) => orcamentosPorCategoria[categoria] ?? 0;
  double getSaldo(String categoria) => saldoPorCategoria[categoria] ?? 0;
}
