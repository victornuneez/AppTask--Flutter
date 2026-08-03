import 'package:apptask_flutter/screens/phrases_screen.dart';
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
      body: Center(
        child: Column(
          children: [
            Text(
              'Bienvenido a la App de Tareas',
            ),
            ElevatedButton(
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
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) {
                          return const PhrasesScreen();
                        },
                  ),
                );
              },
              child: Text(
                'Frases del dia',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
