import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/cadastro_controller.dart';

class CadastroView extends StatefulWidget {
  const CadastroView({super.key});

  @override
  State<CadastroView> createState() => _CadastroViewState();
}

class _CadastroViewState extends State<CadastroView> {
  final ctrl = GetIt.I.get<CadastroController>(); 
  final _formKey = GlobalKey<FormState>();

  bool obscureSenha = true;
  bool obscureConfirmarSenha = true;

  static const Color _darkFillColor = Color(0xFF202020);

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

  Widget _buildPasswordField(TextEditingController controller, String label, bool obscureText, VoidCallback onToggle) {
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
        obscureText: obscureText,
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

          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility_off : Icons.visibility,
              color: fieldTextColor, 
            ),
            onPressed: onToggle,
          ),
        ),
        validator: (value) {
          String? errorMessage = ctrl.validarSenha(value);
          if (errorMessage != null) {
            return errorMessage;
          }
          return null;
        },
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary, 
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        
        title: Text(
          'Cadastro',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24, 
            color: colorScheme.onPrimary, 
          ),
        ),
        
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context), 
        ),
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
                  color: colorScheme.primary, 
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: colorScheme.onSurface, 
                    width: 2,
                  ), 
                ),
                child: Icon(
                  Icons.person_add_rounded,
                  color: colorScheme.onPrimary,
                  size: 45,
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

              _buildTextField(ctrl.txtNome, 'Nome Completo *', ctrl.validarNome),
              _buildTextField(ctrl.txtEmail, 'E-mail *', ctrl.validarEmail, TextInputType.emailAddress),
              _buildTextField(ctrl.txtTelefone, 'Telefone (com ddd) *', ctrl.validarTelefone, TextInputType.phone),
              
              _buildPasswordField(ctrl.txtSenha, 'Senha *', obscureSenha, () {
                setState(() { obscureSenha = !obscureSenha; });
              }),
              _buildPasswordField(ctrl.txtConfirmarSenha, 'Confirmar Senha *', obscureConfirmarSenha, () {
                setState(() { obscureConfirmarSenha = !obscureConfirmarSenha; });
              }),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ctrl.cadastrar(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary, 
                  foregroundColor: colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: const Text('Cadastrar'),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Já possui cadastro?', style: TextStyle(fontSize: 16, color: colorScheme.onSurface)),

                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, 'home'),
                    child: Text(
                      'Fazer login',
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 16, 
                        color: colorScheme.primary, 
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
