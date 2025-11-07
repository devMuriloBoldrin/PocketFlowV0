import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/esqueceu_controller.dart';

class EsqueceuView extends StatefulWidget {
  const EsqueceuView({super.key});

  @override
  State<EsqueceuView> createState() => _EsqueceuViewState();
}

class _EsqueceuViewState extends State<EsqueceuView> {
  final ctrl = GetIt.I.get<EsqueceuController>();
  final _formKey = GlobalKey<FormState>();

  static const Color _darkFillColor = Color(0xFF202020);

  Widget _buildTextField(TextEditingController controller, String label, String? Function(String? value) validator, [TextInputType? keyboardType, bool obscureText = false]) {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    
    final fieldFillColor = isLight ? Colors.grey[200] : _darkFillColor; 
    final fieldTextColor = colorScheme.onSurface; 
    final focusedColor = colorScheme.primary; 
    final iconColor = colorScheme.primary; 
    
    final labelTextColor = isLight ? Colors.grey[600] : Colors.grey[400];
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: TextStyle(color: fieldTextColor),
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          labelText: label,
          labelStyle: TextStyle(color: labelTextColor, fontSize: 18), 

          prefixIcon: Icon(Icons.email_rounded, color: iconColor, size: 25),
          
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: focusedColor, width: 3)
          ),
          
        ),
        validator: (value) {
          return validator(value); 
        },
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final Color textColor = colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary, 
        iconTheme: IconThemeData(color: colorScheme.onPrimary), 
        
        title: Text(
          'Recuperar Senha',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24, 
            color: colorScheme.onPrimary, 
          ),
        ),
      ),
      
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12), 
                decoration: BoxDecoration(
                  color: colorScheme.primary, 
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: colorScheme.onSurface, 
                    width: 2,
                  ), 
                ),
                child: Icon(
                  Icons.email_rounded,
                  color: colorScheme.onPrimary, 
                  size: 100,
                ),
              ),

              const SizedBox(height: 50),

              Text(
                'Esqueceu sua senha?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22, 
                  color: textColor, 
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Nos informe o E-mail cadastrado para recuperar sua senha.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20, 
                  color: textColor, 
                ),
              ),

              const SizedBox(height: 20),

              _buildTextField(ctrl.txtEmail, 'E-mail', ctrl.validarEmail, TextInputType.emailAddress), 

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ctrl.enviarRecuperacao(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary, 
                  foregroundColor: colorScheme.onPrimary, 
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: const Text('Recuperar Senha'),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'Voltar para login',
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 16, 
                    color: colorScheme.primary, 
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
