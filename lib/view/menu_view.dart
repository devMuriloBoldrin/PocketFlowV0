import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/menu_controller.dart' as menu;
import '../controller/theme_controller.dart';

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  final menu.MenuController controller = menu.MenuController();
  final themeController = GetIt.I.get<ThemeController>();

  final Map<String, bool> _isHovering = {
    'transacao': false,
    'resumo': false,
    'relatorio': false,
    'orcamento': false,
  };

  void _setHovering(String route, bool isHovering) {
    setState(() {
      _isHovering[route] = isHovering;
    });
  }

  Widget _buildGridItem(BuildContext context, String titulo, IconData icone, String rota) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;
    final isHovering = _isHovering[rota] ?? false;
    final primaryColor = colorScheme.primary;

    final cardBackgroundColor = isDark ? colorScheme.surface : Colors.white;
    final iconColor = colorScheme.primary;
    final textColor = colorScheme.onSurface;

    final cardBorderColor = isHovering
        ? primaryColor
        : (isDark ? Colors.grey.shade700 : Colors.grey.shade300);
    final cardBorderWidth = isHovering ? 3.0 : 1.0;

    return MouseRegion(
      onEnter: (event) => _setHovering(rota, true),
      onExit: (event) => _setHovering(rota, false),
      child: GestureDetector(
        onTap: () => controller.navegarPara(context, rota),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: cardBackgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: cardBorderColor,
              width: cardBorderWidth,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.transparent : Colors.grey.shade400,
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, size: 50, color: iconColor),
              const SizedBox(height: 10),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    final IconData themeIcon = isDark ? Icons.light_mode : Icons.dark_mode;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        
        title: Text(
          'Menu',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24, 
            color: colorScheme.onPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(themeIcon),
            onPressed: themeController.toggleTheme,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Center(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 45,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildGridItem(context, 'Transação', Icons.add, 'transacao'),
                _buildGridItem(context, 'Resumo', Icons.pie_chart, 'resumo'),
                _buildGridItem(context, 'Relatório', Icons.receipt_long, 'relatorio'),
                _buildGridItem(context, 'Orçamento', Icons.request_quote, 'orcamento'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}