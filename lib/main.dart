import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import 'controller/theme_controller.dart';
import 'controller/home_controller.dart';
import 'controller/cadastro_controller.dart';
import 'controller/esqueceu_controller.dart';
import 'controller/transacao_controller.dart';
import 'controller/resumo_controller.dart';
import 'controller/relatorio_controller.dart';
import 'controller/orcamento_controller.dart';
import 'controller/sobre_controller.dart';
import 'controller/menu_controller.dart' as app_menu;

import 'view/home_view.dart';
import 'view/menu_view.dart';
import 'view/cadastro_view.dart';
import 'view/esqueceu_view.dart';
import 'view/transacao_view.dart';
import 'view/resumo_view.dart';
import 'view/relatorio_view.dart';
import 'view/orcamento_view.dart';
import 'view/sobre_view.dart';

final g = GetIt.instance;

void setupLocator() {
  g.registerSingleton<ThemeController>(ThemeController());
  g.registerLazySingleton<app_menu.MenuController>(() => app_menu.MenuController());
  g.registerSingleton<HomeController>(HomeController());
  g.registerSingleton<CadastroController>(CadastroController());
  g.registerSingleton<EsqueceuController>(EsqueceuController());
  g.registerSingleton<TransacaoController>(TransacaoController());
  g.registerSingleton<ResumoController>(ResumoController());
  g.registerSingleton<RelatorioController>(RelatorioController());
  g.registerSingleton<OrcamentoController>(OrcamentoController());
  g.registerSingleton<SobreController>(SobreController());
}


void main() {
  setupLocator();

  runApp(
    ChangeNotifierProvider(
      create: (_) => g<ThemeController>(), // usando GetIt + Provider
      child: DevicePreview(
        enabled: true,
        builder: (context) => const MainApp(),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  static const Color primaryBlue = Color(0xFF007AFF); // Azul Moderno para Branding
  static const Color incomeGreen = Color(0xFF4CAF50); // Verde para Receita (uso em Widgets)
  static const Color expenseRed = Color(0xFFE53935); // Vermelho para Despesa/Erro (uso em Widgets e Tema)
  static const Color darkBackground = Color.fromARGB(255, 40, 40, 40); // Cinza Escuro para Fundo do Dark Mode

  // =======================================================
  // FUNÇÃO AUXILIAR PARA O TEMA DE INPUTS (Evita duplicação de código entre Light e Dark Mode)
  // =======================================================

  InputDecorationTheme _buildInputDecorationTheme(Color primary, Color error) {
    return InputDecorationTheme(
      // Define a cor de erro globalmente
      errorStyle: TextStyle(
        color: error,
        fontSize: 14,
      ), 
      // Borda focada (sem erro) -> Usa a cor primária (Azul)
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primary, width: 2),
      ),
      // Borda focada com erro -> Usa a cor de erro (Vermelho)
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: error, width: 3), 
      ),
      // Borda com erro (desfocada) -> Usa a cor de erro (Vermelho)
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: error, width: 2), 
      ),
      // Borda padrão e enabled (sem foco e sem erro)
      border: const OutlineInputBorder(), 
      enabledBorder: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Acessa o controlador de tema, que foi exposto pelo ChangeNotifierProvider na função main()
    final themeController = Provider.of<ThemeController>(context);

    final lightTheme = ThemeData(
      brightness: Brightness.light, 
      // DEFINIÇÃO DA PALETA DE CORES DO APP (LIGHT MODE)
      colorScheme: ColorScheme.light(
        primary: primaryBlue,
        secondary: primaryBlue,
        surface: Colors.white, // Fundo principal da tela 
        onSurface: Colors.black, // Cor do texto no fundo 
        error: expenseRed,
        onPrimary: Colors.white,
      ),
      primarySwatch: Colors.blue, 
      inputDecorationTheme: _buildInputDecorationTheme(primaryBlue, expenseRed),
    );

    final darkTheme = ThemeData(
      brightness: Brightness.dark, 
      // DEFINIÇÃO DA PALETA DE CORES DO APP (DARK MODE)
      colorScheme: ColorScheme.dark(
        primary: primaryBlue, // Mantém a cor principal para branding
        secondary: primaryBlue,
        surface: darkBackground, // Fundo escuro
        onSurface: Colors.white, // Texto branco para alto contraste
        error: expenseRed, // Mantém a cor de erro (vermelho)
        onPrimary: Colors.white,
      ),
      primarySwatch: Colors.blue, // Necessário para gerar tons de azul
      inputDecorationTheme: _buildInputDecorationTheme(primaryBlue, expenseRed),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navegação',
      
      theme: lightTheme, 
      darkTheme: darkTheme, 
      themeMode: themeController.themeMode, 
      
      initialRoute: 'home',
      routes: {
        'home': (context) => const HomeView(),
        'cadastro': (context) => const CadastroView(),
        'esqueceu': (context) => const EsqueceuView(),
        'menu': (context) => const MenuView(),
        'transacao': (context) => const TransacaoView(),
        'resumo': (context) => const ResumoView(),
        'relatorio': (context) => const RelatorioView(),
        'orcamento': (context) => const OrcamentoView(),
        'sobre': (context) => SobreView()
      },
    );
  }
}
