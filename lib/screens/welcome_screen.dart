import 'package:apptask_flutter/screens/phrases_screen.dart';
import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'task_list_screen.dart';

class WelcomeScreen
    extends
        StatelessWidget {
  const WelcomeScreen({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'Inicio',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Bienvenido a la App de Tareas',
              style: TextStyle(
                fontSize: 22,
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              onPressed: () {
                Navigator.push(
                  context, // Representa la ubicacion desde donde partir para navegar a la nueva pantalla.
                  MaterialPageRoute(
                    // le indica a push que pantalla agregar
                    // MaterialPageRoute es un objeto que envuelve la nueva pantalla para que Navigator pueda mostrarla y administrarla.
                    builder: // Le otorga a flutter una funcion que podra ejecutar cuando necesite crear la nueva pantalla a mostrar.
                        (
                          context, // Pertenece a la nueva pantalla que se esta construyendo.
                        ) {
                          return const TaskListScreen();
                        },
                  ),
                );
              },
              child: Text(
                'Mis tareas',
                style: TextStyle(
                  color: AppColors.text,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) {
                          return const MotivationScreen();
                        },
                  ),
                );
              },
              child: Text(
                'Frases del dia',
                style: TextStyle(
                  color: AppColors.text,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
