import 'package:apptask_flutter/models/task.dart';
import 'package:apptask_flutter/services/background_app_color.dart';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class TaskDetailScreen
    extends
        StatelessWidget {
  // Propiedad task que recibe los datos de la tarea
  final Task task;

  TaskDetailScreen({
    super.key,
    required this.task,
  });

  final color = BackgroundAppColor().getBackgroundColor();

  @override
  Widget build(
    BuildContext context,
  ) {
    // ESTRUCTURA BASICA DE LA PANTALLA
    return Scaffold(
      backgroundColor: color,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'Detalle',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // CENTRALIZA EL CONTENIDO PRINCIPAL
      body: Center(
        // WIDGET QUE PONE LIMITES DE TAMANHO
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 450,
          ),

          // WIDGET QUE CREA LA CARD
          child: Card(
            color: AppColors.card,
            child: SizedBox(
              width: 300,
              height: 300,
              child: Padding(
                padding: EdgeInsets.all(
                  16,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // MUESTRA EL TITULO DE LA TAREA
                    Text(
                      task.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),

                    // MUESTRA LA DESCRIPCION DE LA TAREA
                    Text(
                      task.description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.text,
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
