import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/sobre_controller.dart';

class SobreView extends StatelessWidget {
  SobreView({super.key});

  final ctrl = GetIt.I.get<SobreController>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final Color textColor = colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        
        title: Text(
          'Sobre o PocketFlow', 
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24, 
            color: colorScheme.onPrimary, 
          )
        ),
      ),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(45),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            // TÍTULO 1
            Text(
              'Objetivos',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24, 
                color: textColor, 
              ),
            ),

            const SizedBox(height: 25),

            Text(
              ctrl.objetivo,
              textAlign: TextAlign.justify, 
              style: TextStyle(
                fontSize: 18, 
                color: textColor, 
              ),
            ),

            const SizedBox(height: 25),

            Text(
              'Desenvolvido por',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22, 
                color: textColor, 
              ),
            ),

            const SizedBox(height: 15),

            Text(
              "Murilo Corsi Boldrin",
              style: TextStyle(
                fontSize: 18, 
                color: textColor, 
              ),
            ),
          ],
        ),
      ),
    );
  }
}
