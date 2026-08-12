import 'package:apptask_flutter/services/background_app_color.dart';
import 'package:apptask_flutter/services/number_task.dart';
import 'package:apptask_flutter/services/order_task_list.dart';
import 'package:apptask_flutter/services/task_storage.dart';
import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:apptask_flutter/widgets/task_card.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';
import './task_details_screen.dart';

// Widget que representa y maneja la pantalla de lista de tareas
class TaskListScreen
    extends
        StatefulWidget {
  const TaskListScreen({
    super.key,
  });

  // Metodo que crea y conecta el estado de la pantalla con el Widget TaskListScreen.
  @override
  State<
    TaskListScreen
  >
  createState() {
    return _TaskListScreenState();
  }
}

// Clase que representa y controla el estado de la interfaz.
class _TaskListScreenState
    extends
        State<
          TaskListScreen
        > {
  // Instanciamos un objeto de la clase que maneja el almacenamiento.
  final TaskStorage storage = TaskStorage();
  final color = BackgroundAppColor().getBackgroundColor();

  // Estado de la interfaz que guarda las tareas.
  List<
    Task
  >
  tasks = [];

  // Flutter llama a este metodo una sola vez cuando la pantalla se crea, carga al estado las tareas obtenidas del almacenamiento local.
  @override
  void initState() {
    super.initState(); // deja preparado correctamente el objeto State para que flutter pueda manejarlo

    loadTasks();
  }

  // Funcion que obtiene la lista de tareas guardadas, las guarda en el estado y notifica a flutter sobre el cambio.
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
  final formKey =
      GlobalKey<
        FormState
      >();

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

// Funcion para actualizar los datos de una tarea.
  Future<
    void
  >
  editTask(
    Task task, Task newTask
  ) async {
    setState(
      () {
        final index = tasks.indexOf(task);
        tasks[index] = newTask;
      },
    );

    await storage.saveTasks(
      tasks,
    );

// Funcion para actualizar estado de una tarea.
  }
  Future<
    void
  >
  updateCompleteTask(
    Task task, bool value
  ) async {
    setState(
      () {
        final index = tasks.indexOf(task);
        Task taskStatus = tasks[index];
        taskStatus.isCompleted = value;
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

// Instancia de la clase que ordena las listas. 
  final orderTaskList = OrderTaskList();
// Instancia de la clase con metodos para devolver el total de tareas, completas e incompletas.
  final taskStadistics = TotalTask();

  @override
  Widget build(
    BuildContext context,
  ) {
    // Lista ordenada de tareas.
    final orderedListTask = orderTaskList.orderList(tasks);
    // Total de tareas, completadas, incompletas.
    final total = taskStadistics.totalTask(tasks);
    final completed = taskStadistics.taskCompleted(tasks);
    final incompleted = taskStadistics.taskIncompleted(tasks);

    // ESTRUTURA BASICA DE LA PANTALLA
    return Scaffold(
      backgroundColor: color,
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

      // MARGEN QUE EVITA QUE LA LISTA NO QUEDE PEGADO A LOS BORDES
      body: Padding(
        padding: EdgeInsets.all(
          16,
        ),

        // WIDGET ORGANIZA WIDGETS EN UNA LISTA CON SCROLL.
        child: ListView(
          children: orderedListTask.map(
            (
              task,
            ) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: 12,
                ),

                // SE ASIGNA UNA CARD QUE VISUALICE CADA TAREA DEL ESTADO
                child: TaskCard(
                  task: task,
                  onDelete: deleteTask,
                  onTap: openTaskDetail,
                  onEdit: editTask,
                  onUpdateIsCompleted: updateCompleteTask,
                ),
              );
            },
          ).toList(),
        ),
      ),
    
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          bottom: 25
        ),
        child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('TOTAL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black),),
                Text(total, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),),
              ],
            ),
            ),
            
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('COMPLETADAS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.green),),
                Text(completed, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),),
              ],
            ),
            ),
            
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('INCOMPLETAS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15,color: Colors.red),),
                Text(incompleted, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),),
              ],
            ),
            ),
        ],
      ),
        ), 
      

      // BOTON FLOTANTE PARA AGREGAR TAREAS
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          // FUNCION DE FLUTTER PARA ABRIR UNA VENTANA FLOTANTE ENCIMA DE LA PANTALLA ACTUAL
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
                        key: formKey,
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
                          if (!formKey.currentState!.validate()) {
                            return;
                          }

                          // Crea on objeto que guarda los inputs del usuario.
                          final task = Task(
                            title: titleController.text,
                            description: descriptionController.text,
                            isCompleted: false,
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
        // ICONO DE +
        child: Icon(
          Icons.add,
          color: AppColors.secondary,
        ),
      ),
    );
  }
}
