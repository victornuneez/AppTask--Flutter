import 'package:apptask_flutter/screens/phrases_screen.dart';
import 'package:apptask_flutter/services/background_app_color.dart';
import 'package:apptask_flutter/services/welcome_gretting.dart';
import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'task_list_screen.dart';

// Widget que representa la pantalla de bienvenida a la app.
class WelcomeScreen
    extends
        StatelessWidget {
  WelcomeScreen({
    super.key,
  });

  final gretting = WelcomeGretting().getGretting();
  final color = BackgroundAppColor().getBackgroundColor();

  @override
  Widget build(
    BuildContext context,
  ) {
    // Widget que proporciona una estructura basica de la pantalla
    return Scaffold(
      backgroundColor: color,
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
            // WIDGET QUE DIBUJA EL TEXTO DE BIENVENIDA
            Text(
              gretting,
              style: TextStyle(
                fontSize: 22,
                color: AppColors.text,
                fontWeight: FontWeight.bold,
              ),
            ),

            // WIDGET QUE PROPORCIONA ESPACIO
            SizedBox(
              height: 20,
            ),

            // BOTON DE NAVEGACION A LA PANTALLA DE LISTA DE TAREAS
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
                          return TaskListScreen();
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

            // BOTON DE NAVEGACION A LA PANTALLA DE FRASES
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
