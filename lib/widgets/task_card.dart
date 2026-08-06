import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';

// Widget reutilizable que representa visualmente una tarea.
class TaskCard
    extends
        StatelessWidget {
  final Task task;
  // VoidCallBack es un tipo definido por flutter/dart para representar una funcion que no recibe parametros y no devuelve ningun valor.
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    //Widget que detecta acciones que hace el usuario con la pantalla, agrega funcionalidad a la Card.
    return GestureDetector(
      onTap: onTap,

      // WIDGET VISUAL QUE FORMA LA CARD.
      child: Card(
        color: AppColors.card,
        child: Padding(
          padding: EdgeInsets.all(
            12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                task.title,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // BOTON PARA BORRAR UNA TAREA.
              IconButton(
                onPressed: onDelete,
                icon: Icon(
                  Icons.delete,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
