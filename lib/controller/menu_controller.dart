import 'package:flutter/material.dart';
import '../view/transacao_view.dart';
import '../view/resumo_view.dart';
import '../view/orcamento_view.dart';
import '../view/relatorio_view.dart';

class MenuController {
  void navegarPara(BuildContext context, String rota) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) {
        if (rota == 'transacao') {
          return TransacaoView();
        } else if (rota == 'resumo') {
          return ResumoView();
        } else if (rota == 'orcamento') {
          return OrcamentoView();
        } else if (rota == 'relatorio') {
          return RelatorioView();
        } else {
          return Container(); 
        }
      }),
    );
  }
}
