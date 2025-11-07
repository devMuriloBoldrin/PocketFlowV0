import 'package:flutter/material.dart';

class HomeController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  String? validarEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'O e-mail não pode ser vazio.';
    }
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) { // Para o formato de E-mail xxx@xxx.xxx
      return 'Formato de e-mail inválido.';
    }
    return null;
  }

  String? validarSenha(String? value) {
    if (value == null || value.isEmpty) {
      return 'A senha não pode ser vazia.';
    }
    if (value.length < 6) {
      return 'A senha deve ter pelo menos 6 caracteres.';
    }
    return null;
  }

  void login(BuildContext context) {
    final email = emailController.text.trim();
    final senha = senhaController.text.trim();

    final emailErro = validarEmail(email);
    final senhaErro = validarSenha(senha);

    if (emailErro == null && senhaErro == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login realizado com sucesso!'))
      );
      Navigator.pushNamed(context, 'menu');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(emailErro ?? senhaErro!))
      );
    }
  }

  void abrirSobre(BuildContext context) {
    Navigator.pushNamed(context, 'sobre');
  }
}