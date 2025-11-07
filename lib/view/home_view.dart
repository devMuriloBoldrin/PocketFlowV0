import 'package:flutter/material.dart';
import '../controller/home_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get_it/get_it.dart';
import '../controller/theme_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeController controller = HomeController();
  final _formKey = GlobalKey<FormState>();
  final themeController = GetIt.I.get<ThemeController>(); 

  Widget _buildLogo(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;
    final onSurfaceColor = colorScheme.onSurface;
    final isDark = colorScheme.brightness == Brightness.dark;

    final Color neonBlue = primaryColor.withAlpha(204); 
    
    final Color shadowColor = isDark ? neonBlue : Colors.black.withAlpha(76); 

    final List<Shadow> shadows = isDark
        ? [
            Shadow(
              blurRadius: 8.0,
              color: neonBlue, 
              offset: Offset(0, 0),
            ),
            Shadow(
              blurRadius: 2.0,
              color: Colors.black, 
              offset: Offset(2, 2),
            ),
          ]
        : [
            Shadow(
              blurRadius: 3.0,
              color: shadowColor, 
              offset: Offset(1, 1),
            ),
          ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.currency_exchange_rounded, 
          color: primaryColor, 
          size: 100, 
          shadows: shadows,
        ),
        const SizedBox(height: 10),

        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Pocket',
              style: GoogleFonts.paytoneOne(
                color: primaryColor,
                fontWeight: FontWeight.w500,
                fontSize: 64,
                shadows: shadows, 
              ),
            ),
            Text(
              'Flow',
              style: GoogleFonts.luckiestGuy(
                color: onSurfaceColor,
                fontWeight: FontWeight.w400,
                fontSize: 48,
                shadows: shadows, 
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        
        Text(
          'BY MCB',
          style: GoogleFonts.oswald(
            color: isDark ? onSurfaceColor : Colors.grey[600], 
            fontWeight: FontWeight.w800,
            fontSize: 20,
            letterSpacing: 2,
            shadows: shadows, 
          ),
        ),
      ],
    );
  }

  Widget _buildThemedTextFormField(
    BuildContext context,
    TextEditingController controller,
    IconData icon,
    String labelText,
    String? Function(String?) validator, {
    bool obscureText = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    
    final fieldFillColor = isLight ? Colors.grey[200] : Colors.grey.shade800; 
    final fieldTextColor = colorScheme.onSurface; 
    final iconColor = colorScheme.primary; 
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: TextInputType.emailAddress,
      style: TextStyle(color: fieldTextColor), 
      decoration: InputDecoration(
        filled: true,
        fillColor: fieldFillColor, 
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: iconColor, size: 25), 
            const SizedBox(width: 10),
            Text(labelText, style: TextStyle(fontSize: 18, color: fieldTextColor)),
          ],
        ),
      ),
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final Color textColor = colorScheme.onSurface;
    final isDark = colorScheme.brightness == Brightness.dark;
    final themeIcon = isDark ? Icons.light_mode : Icons.dark_mode;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              themeIcon, 
              color: colorScheme.onSurface, 
            ),
            onPressed: themeController.toggleTheme, 
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20), 
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 6),

                  _buildLogo(context),

                  const SizedBox(height: 25),

                  _buildThemedTextFormField(
                    context,
                    controller.emailController,
                    Icons.email_rounded,
                    'E-mail',
                    controller.validarEmail,
                  ),

                  const SizedBox(height: 15),

                  _buildThemedTextFormField(
                    context,
                    controller.senhaController,
                    Icons.lock_rounded,
                    'Senha',
                    controller.validarSenha,
                    obscureText: true,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        controller.login(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary, 
                      foregroundColor: colorScheme.onPrimary, 
                      padding: const EdgeInsets.symmetric(horizontal:40, vertical: 20),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    child: const Text('Entrar'),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Não possui uma conta?', style: TextStyle(fontSize: 16, color: textColor)),

                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, 'cadastro'),
                        child: Text(
                          'Cadastrar-se',
                          style: TextStyle(
                            fontWeight: FontWeight.bold, 
                            fontSize: 16, 
                            color: colorScheme.primary, 
                          ),
                        ),
                      ),
                    ],
                  ),
                    
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Esqueceu a senha?', style: TextStyle(fontSize: 16, color: textColor)), 

                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, 'esqueceu'),
                        child: Text(
                          'Clique aqui',
                          style: TextStyle(
                            fontWeight: FontWeight.bold, 
                            fontSize: 16, 
                            color: colorScheme.primary, 
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  TextButton(
                    onPressed: () => controller.abrirSobre(context),
                    child: Text(
                      'Sobre',
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 18,
                        color: colorScheme.primary, 
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}