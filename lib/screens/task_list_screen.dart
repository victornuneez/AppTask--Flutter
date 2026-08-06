import 'package:apptask_flutter/services/task_storage.dart';
import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:apptask_flutter/widgets/task_card.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';
import './task_details_screen.dart';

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
  // Instanciamos un objeto de la clase que maneja el almacenamiento de SharedPreferrence.
  final TaskStorage storage = TaskStorage();

  // Estado de la interfaz que guarda las tareas.
  List<
    Task
  >
  tasks = [];

  @override
  void initState() {
    super.initState();

    loadTasks();
  }

  // Funcion que obtiene la lista de tareas guardadas en SharedPreferences, notifica a flutter sobre el cambio y asigna al estado esa lista.
  Future<
    void
  >
  loadTasks() async {
    final loadedTasks = await storage.getTasks();

    setState(
      () {
        tasks = loadedTasks;
      },
    );
  }

  // Objetos controllers que guardaran el titulo y descripcion insertado por el usuario para crear una nueva tarea.
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  // Funcion que elimina una tarea y avisa a flutter del cambio en el estado.
  Future<
    void
  >
  deleteTask(
    Task task,
  ) async {
    setState(
      () {
        tasks.remove(
          task,
        );
      },
    );

    await storage.saveTasks(
      tasks,
    );
  }

  // Funcion auxiliar para guardar una tarea, notifica el cambio de estado y guarda la nueva tarea en SharedPreference.
  Future<
    void
  >
  addTask(
    Task task,
  ) async {
    setState(
      () {
        tasks.add(
          task,
        );
      },
    );

    await storage.saveTasks(
      tasks,
    );
  }

  // Funcion que crea y navega a la pantalla de detalles de una tarea.
  void openTaskDetail(
    Task task,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (
              context,
            ) {
              return TaskDetailScreen(
                task: task,
              );
            },
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'Lista de Tareas',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(
          16,
        ),
        child: ListView(
          children: tasks.map(
            (
              task,
            ) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: 12,
                ),
                child: TaskCard(
                  task: task,
                  onDelete: () {
                    deleteTask(
                      task,
                    );
                  },
                  onTap: () {
                    openTaskDetail(
                      task,
                    );
                  },
                ),
              );
            },
          ).toList(),
        ),
      ),

      // Boton flotante para agregar tareas.
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (
                  context,
                ) {
                  return AlertDialog(
                    content: SizedBox(
                      height: 150,
                      child: Column(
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
                    ),
                    actions: [
                      ElevatedButton(
                        onPressed: () async {
                          // Crea on objeto que guarda los inputs del usuario.
                          final task = Task(
                            title: titleController.text,
                            description: descriptionController.text,
                          );

                          // Usamos el metodo para guardar la tarea nueva y actualizar la interfaz
                          await addTask(
                            task,
                          );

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
          color: AppColors.secondary,
        ),
      ),
    );
  }
}
