import 'package:flutter/material.dart';

class ResumoController extends ChangeNotifier {
  String filtroSelecionado = 'Mês';
  DateTime dataReferencia = DateTime.now();

  List<Map<String, dynamic>> todasTransacoes = [];
  List<Map<String, dynamic>> transacoesFiltradas = [];

  double totalReceitas = 0;
  double totalDespesas = 0;
  double saldo = 0;

  void carregarTransacoes(List<Map<String, dynamic>> transacoes) {
    todasTransacoes = transacoes;
    aplicarFiltro();
  }

  void alterarFiltro(String novoFiltro) {
    filtroSelecionado = novoFiltro;
    aplicarFiltro();
    notifyListeners();
  }

  void alterarDataReferencia(DateTime novaData) {
    dataReferencia = novaData;
    aplicarFiltro();
    notifyListeners();
  }

  void aplicarFiltro() {
    transacoesFiltradas = todasTransacoes.where((transacao) {
      final data = transacao['data'] as DateTime;

      switch (filtroSelecionado) {
        case 'Dia':
          return data.day == dataReferencia.day &&
                 data.month == dataReferencia.month &&
                 data.year == dataReferencia.year;
        case 'Semana':
          final inicioSemana = dataReferencia.subtract(Duration(days: dataReferencia.weekday - 1));
          final fimSemana = inicioSemana.add(Duration(days: 6));
          return data.isAfter(inicioSemana.subtract(Duration(seconds: 1))) &&
                 data.isBefore(fimSemana.add(Duration(days: 1)));
        case 'Mês':
          return data.month == dataReferencia.month &&
                 data.year == dataReferencia.year;
        case 'Ano':
          return data.year == dataReferencia.year;
        default:
          return true;
      }
    }).toList();

    calcularTotais();
  }

  void calcularTotais() {
    totalReceitas = 0;
    totalDespesas = 0;

    for (var transacao in transacoesFiltradas) {
      final valor = transacao['valor'] as double;
      final tipo = transacao['tipo'] as String;

      if (tipo == 'Receita') {
        totalReceitas += valor;
      } else if (tipo == 'Despesa') {
        totalDespesas += valor;
      }
    }

    saldo = totalReceitas - totalDespesas;
  }
}
