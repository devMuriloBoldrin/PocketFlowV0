import 'package:flutter/material.dart';

class TransacaoController extends ChangeNotifier {
  final txtDescricao = TextEditingController();
  final txtValor = TextEditingController();
  DateTime? dataSelecionada;
  String tipoSelecionado = 'Receita'; 
  String? categoriaSelecionada;

  final List<String> categoriasReceita = ['Salário', 'Freelance', 'Investimentos'];
  final List<String> categoriasDespesa = ['Alimentação', 'Transporte', 'Lazer', 'Saúde'];

  String? validarDescricao(String? value) {
    if (value == null || value.isEmpty) return 'Descrição não pode ser vazia';
    if (value.length < 3) return 'Descrição muito curta';
    return null;
  }

  String? validarValor(String? value) {
    if (value == null || value.isEmpty) return 'Valor não pode ser vazio';
    final valor = double.tryParse(value.replaceAll(',', '.'));
    if (valor == null || valor <= 0) return 'Valor inválido';
    return null;
  }

  String? validarData(DateTime? value) {
    if (value == null) return 'Selecione uma data';
    return null;
  }

  String? validarCategoria(String? value) {
    if (value == null || value.isEmpty) return 'Selecione uma categoria';
    return null;
  }

  void cadastrarTransacao(BuildContext context) {
    if (validarDescricao(txtDescricao.text) == null &&
        validarValor(txtValor.text) == null &&
        validarData(dataSelecionada) == null &&
        validarCategoria(categoriaSelecionada) == null) {
      
      final tipo = tipoSelecionado;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$tipo cadastrada com sucesso!')),
      );

      Navigator.pop(context);
    }
  }

  void selecionarData(DateTime data) {
    dataSelecionada = data;
    notifyListeners();
  }

  void alterarTipo(String novoTipo) {
    tipoSelecionado = novoTipo;
    categoriaSelecionada = null;
    notifyListeners();
  }

  void selecionarCategoria(String categoria) {
    categoriaSelecionada = categoria;
    notifyListeners();
  }

  List<String> get categoriasAtuais {
    return tipoSelecionado == 'Receita' ? categoriasReceita : categoriasDespesa;
  }
}
