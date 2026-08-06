// Este archivo levanta la aplicacion y prepara la estructura inicial

import 'package:apptask_flutter/screens/welcome_screen.dart';
import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';

// Punto de partida de ejecucion de la app, que flutter usa para ejecutar la aplicacion
void
main() => runApp(
  const MyApp(),
);

class MyApp
    extends
        StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    // Configura los elementos generales.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.secondary,
      ),
      home: Scaffold(
        body: const Center(
          child: WelcomeScreen(),
        ),
      ),
    );
  }
}
