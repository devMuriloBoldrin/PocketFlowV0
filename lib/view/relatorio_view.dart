import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/relatorio_controller.dart';
import '../controller/theme_controller.dart';

class RelatorioView extends StatefulWidget {
  const RelatorioView({super.key});

  @override
  State<RelatorioView> createState() => _RelatorioViewState();
}

class _RelatorioViewState extends State<RelatorioView> {
  final ctrl = GetIt.I.get<RelatorioController>();
  final themeController = GetIt.I.get<ThemeController>();
  static const Color _darkFillColor = Color(0xFF202020);

  @override
  void initState() {
    super.initState();
    ctrl.addListener(_updateView);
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
                  buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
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

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    final IconData themeIcon = isDark ? Icons.light_mode : Icons.dark_mode;
    final Color iconHighlightColor = colorScheme.primary;
    final Color buttonColor = const Color(0xFF4CAF50); // Verde para Exportar/Salvar

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        
        title: Text(
          'Relatório',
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

            const SizedBox(height: 40),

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
                Icons.picture_as_pdf_rounded,
                color: colorScheme.onPrimary,
                size: 80,
              ),
            ),

            const SizedBox(height: 60),

            Text(
              'Gerar relatório por período',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: colorScheme.onSurface,
              ),
            ),

            _buildDropdownFiltro(),
            _buildDatePicker(),

            const SizedBox(height: 80),

            ElevatedButton(
              onPressed: () {
                final messenger = ScaffoldMessenger.of(context); 

                ctrl.exportarRelatorioComoPDF().then((_) {
                  messenger.showSnackBar(
                    const SnackBar(content: Text('Relatório exportado com sucesso!')),
                  );
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              child: const Text('Exportar PDF'),
            ),
          ],
        ),
      ),
    );
  }
}
