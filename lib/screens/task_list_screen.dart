import 'package:apptask_flutter/widgets/task_card.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskListScreen
    extends
        StatefulWidget {
  const TaskListScreen({
    super.key,
  });

  @override
  State<
    TaskListScreen
  >
  createState() {
    return _TaskListScreenState();
  }
}

class _TaskListScreenState
    extends
        State<
          TaskListScreen
        > {
  // Objetos controllers que guardaran el titulo y descripcion insertado por el usuario para crear una nueva tarea.
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  // Estado de la interfaz que guarda las tareas.
  List<
    Task
  >
  tasks = [];

  // Funcion que elimina una tarea y avisa a flutter del cambio en el estado.
  void deleteTask(
    Task task,
  ) {
    setState(
      () {
        tasks.remove(
          task,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: ListView(
        children: tasks.map(
          (
            task,
          ) {
            return TaskCard(
              task: task,
              onDelete: () {
                deleteTask(
                  task,
                );
              },
            );
          },
        ).toList(),
      ),
      // Boton flotante para agregar tareas.
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (
                  context,
                ) {
                  return AlertDialog(
                    content: Column(
                      children: [
                        TextField(
                          controller: titleController,
                          decoration: InputDecoration(
                            labelText: 'Titulo',
                          ),
                        ),
                        TextField(
                          controller: descriptionController,
                          decoration: InputDecoration(
                            labelText: 'Descripcion',
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      ElevatedButton(
                        onPressed: () {
                          // Crea on objeto que guarda los inputs del usuario.
                          final task = Task(
                            title: titleController.text,
                            description: descriptionController.text,
                          );
                          // Notifica a flutter que el estado cambio y se agrega la nueva tarea a la lista de tareas
                          setState(
                            () {
                              tasks.add(
                                task,
                              );
                            },
                          );
                          // Limpia los campos del dialog
                          titleController.clear();
                          descriptionController.clear();
                          // Cierra la ventana de dialog.
                          Navigator.pop(
                            context,
                          );
                        },
                        child: Text(
                          'Guardar',
                        ),
                      ),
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
        child: Icon(
          Icons.add,
        ),
      ),
    );
  }
}
