import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/orcamento_controller.dart';
import '../controller/theme_controller.dart';

class OrcamentoView extends StatefulWidget {
  const OrcamentoView({super.key});

  @override
  State<OrcamentoView> createState() => _OrcamentoViewState();
}

class _OrcamentoViewState extends State<OrcamentoView> {
  final ctrl = GetIt.I.get<OrcamentoController>();
  final themeController = GetIt.I.get<ThemeController>();
  final txtValor = TextEditingController();
  String? categoriaSelecionada;
  static const Color _darkFillColor = Color(0xFF202020);
  static const Color _incomeGreen = Color(0xFF4CAF50); // Verde para Saldo OK
  static const Color _expenseRed = Color(0xFFE53935); // Vermelho para Estourado

  @override
  void initState() {
    super.initState();
    ctrl.addListener(_updateView);
    ctrl.carregarTransacoes([
      {
        'descricao': 'Restaurante',
        'valor': 120.0,
        'data': DateTime.now(),
        'tipo': 'Despesa',
        'categoria': 'Alimentação'
      },
      {
        'descricao': 'Cinema',
        'valor': 60.0,
        'data': DateTime.now(),
        'tipo': 'Despesa',
        'categoria': 'Lazer'
      },
    ]);
    // Definindo orçamentos iniciais para teste
    ctrl.orcamentosPorCategoria = {'Alimentação': 500.0, 'Lazer': 100.0};
  }

  @override
  void dispose() {
    ctrl.removeListener(_updateView);
    txtValor.dispose();
    super.dispose();
  }

  void _updateView() {
    setState(() {});
  }

  Widget _buildDropdownCategoria(List<String> categorias) {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    
    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    final focusedColor = colorScheme.primary;
    final itemTextColor = colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: categoriaSelecionada,
        items: categorias
            .map((cat) => DropdownMenuItem(
                value: cat, 
                child: Text(cat, style: TextStyle(color: itemTextColor))
              ))
            .toList(),
        onChanged: (value) {
          categoriaSelecionada = value;
          _updateView();
        },
        style: TextStyle(color: itemTextColor),
        dropdownColor: colorScheme.surface,
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          labelText: 'Categoria',
          labelStyle: TextStyle(color: labelTextColor),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: focusedColor, width: 3),
          ),
        ),
      ),
    );
  }

  Widget _buildValorField() {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    
    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    final focusedColor = colorScheme.primary;
    final itemTextColor = colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: txtValor,
        keyboardType: TextInputType.number,
        style: TextStyle(color: itemTextColor),
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          labelText: 'Valor do orçamento (R\$)',
          labelStyle: TextStyle(color: labelTextColor),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: focusedColor, width: 3),
          ),
        ),
      ),
    );
  }

  Widget _buildOrcamentoCard(String categoria, double limite, double gasto, double saldo, bool estourado) {
    final colorScheme = Theme.of(context).colorScheme;
    final textColor = colorScheme.onSurface;
    final statusColor = estourado ? _expenseRed : _incomeGreen;

    // Fundo do card: surface com uma borda colorida para indicar o status
    final cardBackgroundColor = colorScheme.surface;
    
    return Card(
      color: cardBackgroundColor,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: statusColor,
          width: 2,
        ),
      ),
      child: ListTile(
        leading: Icon(
          estourado ? Icons.warning_amber_rounded : Icons.check_circle_outline,
          color: statusColor,
        ),
        title: Text(
          categoria,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor),
        ),
        subtitle: Text(
          'Limite: R\$ ${limite.toStringAsFixed(2)}\nGasto: R\$ ${gasto.toStringAsFixed(2)}\nSaldo: R\$ ${saldo.toStringAsFixed(2)}',
          style: TextStyle(fontSize: 16, color: textColor),
        ),
        trailing: saldo >= 0 ? const Icon(Icons.trending_up, color: _incomeGreen) : const Icon(Icons.trending_down, color: _expenseRed),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categorias = ['Alimentação', 'Transporte', 'Lazer', 'Saúde', 'Educação'];
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    final IconData themeIcon = isDark ? Icons.light_mode : Icons.dark_mode;
    final Color iconHighlightColor = colorScheme.primary;
    final Color buttonColor = _incomeGreen;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        
        title: Text(
          'Orçamento Mensal',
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

            const SizedBox(height: 30),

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
                Icons.account_balance_wallet_rounded,
                color: colorScheme.onPrimary,
                size: 80,
              ),
            ),

            const SizedBox(height: 40),

            Text(
              'Defina o limite por categoria',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: colorScheme.onSurface,
              ),
            ),

            _buildDropdownCategoria(categorias),
            _buildValorField(),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (categoriaSelecionada != null && txtValor.text.isNotEmpty) {
                  final valor = double.tryParse(txtValor.text.replaceAll(',', '.'));
                  if (valor != null && valor > 0) {
                    ctrl.definirOrcamento(categoriaSelecionada!, valor);
                    txtValor.clear();
                    _updateView();
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              child: const Text('Salvar Orçamento'),
            ),

            const SizedBox(height: 20),

            // Lista de Orçamentos usando ListenableBuilder para reagir ao Controller
            ListenableBuilder(
              listenable: ctrl,
              builder: (context, child) {
                return ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: ctrl.orcamentosPorCategoria.keys.map((categoria) {
                    final limite = ctrl.getLimite(categoria);
                    final gasto = ctrl.getGasto(categoria);
                    final saldo = ctrl.getSaldo(categoria);
                    final estourado = ctrl.estourouOrcamento(categoria);

                    return _buildOrcamentoCard(categoria, limite, gasto, saldo, estourado);
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
