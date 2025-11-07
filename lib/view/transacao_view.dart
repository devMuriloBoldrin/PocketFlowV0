import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/transacao_controller.dart';
import '../controller/theme_controller.dart';

class TransacaoView extends StatefulWidget {
  const TransacaoView({super.key});

  @override
  State<TransacaoView> createState() => _TransacaoViewState();
}

class _TransacaoViewState extends State<TransacaoView> {
  final ctrl = GetIt.I.get<TransacaoController>();
  final themeController = GetIt.I.get<ThemeController>();
  final _formKey = GlobalKey<FormState>();

  static const Color _darkFillColor = Color(0xFF202020);

  @override
  void initState() {
    super.initState();
    ctrl.addListener(_updateView);
  }

  @override
  void dispose() {
    ctrl.removeListener(_updateView);
    super.dispose();
  }

  void _updateView() {
    setState(() {});
  }

  Widget _buildTextField(TextEditingController controller, String label, String? Function(String? value) validator, [TextInputType? keyboardType]) {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    
    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final fieldTextColor = colorScheme.onSurface; 
    final focusedColor = colorScheme.primary;
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: fieldTextColor), 
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          labelText: label,
          labelStyle: TextStyle(color: labelTextColor),
          
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: focusedColor, width: 3)
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildDropdownTipo() {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;

    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    final focusedColor = colorScheme.primary;
    final itemTextColor = colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: ctrl.tipoSelecionado,
        items: ['Receita', 'Despesa']
            .map((tipo) => DropdownMenuItem(
                value: tipo, 
                child: Text(tipo, style: TextStyle(color: itemTextColor))
              ))
            .toList(),
        onChanged: (value) {
          if (value != null) {
            ctrl.alterarTipo(value);
          }
        },
        style: TextStyle(color: itemTextColor),
        dropdownColor: colorScheme.surface,
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          labelText: 'Tipo *',
          labelStyle: TextStyle(color: labelTextColor),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: focusedColor, width: 3),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Selecione um tipo';
          return null;
        },
      ),
    );
  }

  Widget _buildDropdownCategoria() {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;

    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    final focusedColor = colorScheme.primary;
    final itemTextColor = colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: ctrl.categoriaSelecionada,
        items: ctrl.categoriasAtuais
            .map((cat) => DropdownMenuItem(
                value: cat, 
                child: Text(cat, style: TextStyle(color: itemTextColor))
              ))
            .toList(),
        onChanged: (value) {
          if (value != null) {
            ctrl.selecionarCategoria(value);
          }
        },
        style: TextStyle(color: itemTextColor),
        dropdownColor: colorScheme.surface,
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          labelText: 'Categoria *',
          labelStyle: TextStyle(color: labelTextColor),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: focusedColor, width: 3),
          ),
        ),
        validator: ctrl.validarCategoria,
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
            initialDate: DateTime.now(),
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
            ctrl.selecionarData(data);
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            filled: true,
            fillColor: fieldFillColor,
            labelText: 'Data *',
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
                ctrl.dataSelecionada != null
                    ? '${ctrl.dataSelecionada!.day.toString().padLeft(2, '0')}/${ctrl.dataSelecionada!.month.toString().padLeft(2, '0')}/${ctrl.dataSelecionada!.year}'
                    : 'Selecione uma data',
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
    
    final IconData themeIcon = colorScheme.brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode;
    
    final Color highlightColor = ctrl.tipoSelecionado == 'Receita' 
        ? const Color(0xFF4CAF50)
        : const Color(0xFFE53935);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        
        title: Text(
          'Nova Transação',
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
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: highlightColor,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: colorScheme.onSurface,
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.attach_money_rounded,
                  color: colorScheme.onPrimary,
                  size: 80,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Campos com * são obrigatórios',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: colorScheme.onSurface,
                ),
              ),

              const SizedBox(height: 15),

              _buildTextField(ctrl.txtDescricao, 'Descrição *', ctrl.validarDescricao),
              _buildTextField(ctrl.txtValor, 'Valor (R\$)*', ctrl.validarValor, TextInputType.number),

              _buildDropdownTipo(),
              _buildDropdownCategoria(),

              _buildDatePicker(),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ctrl.cadastrarTransacao(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: highlightColor,
                  foregroundColor: colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: const Text('Salvar Transação'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
