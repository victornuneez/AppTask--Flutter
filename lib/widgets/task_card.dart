import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';

// Widget reutilizable que representa visualmente una tarea.
class TaskCard
    extends
        StatelessWidget {
  final Task task;
  final void Function(Task) onDelete;
  final void Function(Task) onTap;
  final void Function (Task, Task) onEdit;
  final void Function (Task, bool) onUpdateIsCompleted;
  


   const TaskCard({
    super.key,
    required this.task,
    required this.onDelete,
    required this.onTap,
    required this.onEdit,
    required this.onUpdateIsCompleted,

  });

  @override
  Widget build(
    BuildContext context,
  ) {
    //Widget que detecta acciones que hace el usuario con la pantalla, agrega funcionalidad a la Card.
    return GestureDetector(
      onTap: (){
        onTap(task);
      },

      // WIDGET VISUAL QUE FORMA LA CARD.
      child: Card(
        color: task.isCompleted
            ? Colors.lightGreen
            : AppColors.card,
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
          Row(
            children: [

              // OPCION DE MARCAR LA TAREA COMO COMPLETADA
              Checkbox(
                value: task.isCompleted, 
                onChanged: (value){ // Nuevo valor producido por el cambio.
                  onUpdateIsCompleted(task, value!);
                }
                ),

              // BOTON DE EDITAR UNA TAREA  
              IconButton(
                onPressed: (){
                final titleController = TextEditingController();
                final descriptionController = TextEditingController();

                  showDialog(
            context: context,
            builder:
                (
                  context,
                ) {
                  // WIDGET QUE REPRESENTA LA VENTANA Y SU CONTENIDO
                  return AlertDialog(
                    content: SizedBox(
                      height: 155,
                      child: Form(
                        child: Column(
                          children: [
                            // CAMPO DE TITULO
                            TextFormField(
                              maxLength: 25,
                              controller: titleController,
                              decoration: InputDecoration(
                                labelText: 'Titulo',
                              ),
                              validator:
                                  (
                                    value,
                                  ) {
                                    if (value ==
                                            null ||
                                        value.trim().isEmpty) {
                                      return 'Campo requerido';
                                    }
                                    return null;
                                  },
                            ),
                            // CAMPO DE DESCRIPCION
                            TextFormField(
                              maxLength: 31,
                              controller: descriptionController,
                              decoration: InputDecoration(
                                labelText: 'Descripcion',
                              ),
                              validator:
                                  (
                                    value,
                                  ) {
                                    if (value ==
                                            null ||
                                        value.trim().isEmpty) {
                                      return 'Campo requerido';
                                    }
                                    return null;
                                  },
                            ),
                          ],
                        ),
                      ),
                    ),
                    actions: [
                      // BOTON DE GUARDAR
                      ElevatedButton(
                        onPressed: () async {
                        
                          final newTask = Task(
                            title: titleController.text,
                            description: descriptionController.text,
                            isCompleted: false,
                          );

                          onEdit(task, newTask);

                          // Limpia los campos del dialog
                          titleController.clear();
                          descriptionController.clear();

                          // Cierra la ventana de dialog.
                          Navigator.pop(
                            // ignore: use_build_context_synchronously
                            context,
                          );
                        },
                        child: Text(
                          'Guardar',
                        ),
                      ),

                      // BOTON DE CANCELAR
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                          );
                          // Limpia los campos del dialog
                          titleController.clear();
                          descriptionController.clear();
                        },
                        child: Text(
                          'Cancelar',
                        ),
                      ),
                    ],
                  );
                },
          );
                },
                icon: Icon(
                  Icons.edit,
                  color: AppColors.secondary,
                ),
              ),

              // BOTON DE BORRAR UNA TAREA
              IconButton(
                onPressed: () {
                  onDelete(task); 
                  },
                icon: Icon(
                  Icons.delete,
                  color: AppColors.secondary,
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
