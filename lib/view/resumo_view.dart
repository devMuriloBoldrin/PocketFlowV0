import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/resumo_controller.dart';
import '../controller/theme_controller.dart';

class ResumoView extends StatefulWidget {
  const ResumoView({super.key});

  @override
  State<ResumoView> createState() => _ResumoViewState();
}

class _ResumoViewState extends State<ResumoView> {
  final ctrl = GetIt.I.get<ResumoController>();
  final themeController = GetIt.I.get<ThemeController>();
  static const Color _darkFillColor = Color(0xFF202020);

  @override
  void initState() {
    super.initState();
    ctrl.addListener(_updateView);
    // Exemplo de dados simulados (Melhor mover isso para um serviço real)
    ctrl.carregarTransacoes([
      {
        'descricao': 'Salário',
        'valor': 3000.0,
        'data': DateTime.now(),
        'tipo': 'Receita',
        'categoria': 'Salário'
      },
      {
        'descricao': 'Mercado',
        'valor': 250.0,
        'data': DateTime.now(),
        'tipo': 'Despesa',
        'categoria': 'Alimentação'
      },
    ]);
  }

  @override
  void dispose() {
    ctrl.removeListener(_updateView);
    super.dispose();
  }

  void _updateView() {
    setState(() {});
  }

  Widget _buildDropdownFiltro() {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    
    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    final focusedColor = colorScheme.primary;
    final itemTextColor = colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: ctrl.filtroSelecionado,
        items: ['Dia', 'Semana', 'Mês', 'Ano']
            .map((filtro) => DropdownMenuItem(
                value: filtro, 
                child: Text(filtro, style: TextStyle(color: itemTextColor))
              ))
            .toList(),
        onChanged: (value) {
          if (value != null) {
            ctrl.alterarFiltro(value);
          }
        },
        style: TextStyle(color: itemTextColor),
        dropdownColor: colorScheme.surface,
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          labelText: 'Filtrar por',
          labelStyle: TextStyle(color: labelTextColor),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: focusedColor, width: 3),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    
    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    final focusedColor = colorScheme.primary;
    final itemTextColor = colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: InkWell(
        onTap: () async {
          final data = await showDatePicker(
            context: context,
            initialDate: ctrl.dataReferencia,
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
            builder: (context, child) {
              return Theme(
                data: ThemeData(
                  colorScheme: colorScheme,
                  primaryColor: colorScheme.primary,
                  buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
                ),
                child: child!,
              );
            },
          );
          if (data != null) {
            ctrl.alterarDataReferencia(data);
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            filled: true,
            fillColor: fieldFillColor,
            labelText: 'Data de referência',
            labelStyle: TextStyle(color: labelTextColor),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: focusedColor, width: 3),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${ctrl.dataReferencia.day.toString().padLeft(2, '0')}/${ctrl.dataReferencia.month.toString().padLeft(2, '0')}/${ctrl.dataReferencia.year}',
                style: TextStyle(color: itemTextColor),
              ),
              Icon(Icons.calendar_today, color: colorScheme.primary),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResumoCard(String titulo, double valor, Color corBase) {
    final colorScheme = Theme.of(context).colorScheme;
    
    // Cor de fundo do Card: usa o surface do tema
    final cardColor = colorScheme.surface;
    
    // Cor do texto: usa onSurface do tema
    final textColor = colorScheme.onSurface;

    return Card(
      color: cardColor,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: corBase, // Borda usa a cor de status (verde/vermelho/azul)
          width: 2,
        ),
      ),
      child: ListTile(
        leading: Icon(Icons.circle, color: corBase), // Ícone usa a cor de status
        title: Text(
          titulo,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor),
        ),
        trailing: Text(
          'R\$ ${valor.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 18, 
            fontWeight: FontWeight.bold,
            color: corBase // O valor usa a cor de status
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    final IconData themeIcon = isDark ? Icons.light_mode : Icons.dark_mode;
    final Color iconHighlightColor = colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        
        title: Text(
          'Resumo Financeiro',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: iconHighlightColor,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: colorScheme.onSurface,
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.bar_chart_rounded,
                color: colorScheme.onPrimary,
                size: 80,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Resumo por período',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: colorScheme.onSurface,
              ),
            ),

            _buildDropdownFiltro(),
            _buildDatePicker(),

            const SizedBox(height: 20),

            // Cartões de Resumo
            _buildResumoCard('Receitas', ctrl.totalReceitas, const Color(0xFF4CAF50)), // Verde
            _buildResumoCard('Despesas', ctrl.totalDespesas, const Color(0xFFE53935)), // Vermelho
            _buildResumoCard('Saldo', ctrl.saldo, colorScheme.primary), // Azul Principal
          ],
        ),
      ),
    );
  }
}
