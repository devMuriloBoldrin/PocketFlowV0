import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RelatorioController extends ChangeNotifier {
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
          final fimSemana = inicioSemana.add(const Duration(days: 6));
          return data.isAfter(inicioSemana.subtract(const Duration(seconds: 1))) &&
                 data.isBefore(fimSemana.add(const Duration(days: 1)));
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

  String gerarTextoRelatorio() {
    final formatador = DateFormat('dd/MM/yyyy');
    final buffer = StringBuffer();

    buffer.writeln('Relatório de Transações - Filtro: $filtroSelecionado');
    buffer.writeln('Data de referência: ${formatador.format(dataReferencia)}');
    buffer.writeln('----------------------------------------');
    
    for (var transacao in transacoesFiltradas) {
      final tipo = transacao['tipo'];
      final descricao = transacao['descricao'];
      final valor = transacao['valor'];
      final data = formatador.format(transacao['data']);
      final categoria = transacao['categoria'];

      buffer.writeln('$data | $tipo | $categoria | $descricao | R\$ ${valor.toStringAsFixed(2)}');
    }

    buffer.writeln('----------------------------------------');
    buffer.writeln('Total de transações: ${transacoesFiltradas.length}');
    buffer.writeln('Receitas Totais: R\$ ${totalReceitas.toStringAsFixed(2)}');
    buffer.writeln('Despesas Totais: R\$ ${totalDespesas.toStringAsFixed(2)}');
    buffer.writeln('Saldo Total: R\$ ${saldo.toStringAsFixed(2)}');

    return buffer.toString();
  }

  Future<void> exportarRelatorioComoPDF() async {
    final texto = gerarTextoRelatorio();
    debugPrint(texto);
  }
}
