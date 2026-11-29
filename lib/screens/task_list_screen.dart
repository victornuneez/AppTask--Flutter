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

  bool _loading = true;
  bool _saving = false;
  String? _loadError;

  Future<void> loadTasks() async {
    try {
      final loadedTasks = await storage.getTasks();
      if (!mounted) return;
      setState(() {
        tasks = loadedTasks;
        _loadError = null;
      });
    } catch (error) {
      if (mounted) setState(() => _loadError = 'No se pudieron leer las tareas. Los datos guardados no se modificaron.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Persiste primero y actualiza la interfaz solo si el guardado tuvo éxito.
  Future<bool> _save(List<Task> next) async {
    if (_loading || _saving || _loadError != null || !mounted) return false;
    setState(() => _saving = true);
    try {
      await storage.saveTasks(next);
      if (mounted) setState(() => tasks = next);
      return true;
    } catch (error) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudieron guardar las tareas.')),
      );
      return false;
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<bool> deleteTask(Task task) =>
      _save(tasks.where((item) => !identical(item, task)).toList());

  Future<bool> addTask(Task task) => _save([...tasks, task]);

  Future<bool> editTask(Task task, Task newTask) async {
    if (!tasks.contains(task)) return false;
    return _save(tasks.map((item) => identical(item, task) ? newTask : item).toList());
  }

  Future<bool> updateCompleteTask(Task task, bool value) =>
      editTask(task, Task(title: task.title, description: task.description, isCompleted: value));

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
        child: _loading ? const Center(child: CircularProgressIndicator()) : _loadError != null ? Center(child: Text(_loadError!)) : ListView(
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
                  key: ObjectKey(task),
                  enabled: !_saving,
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
        onPressed: _loading || _saving || _loadError != null ? null : () {
          titleController.clear();
          descriptionController.clear();
          // FUNCION DE FLUTTER PARA ABRIR UNA VENTANA FLOTANTE ENCIMA DE LA PANTALLA ACTUAL
          showDialog(
            context: context,
            builder:
                (
                  context,
                ) {
                  // WIDGET QUE REPRESENTA LA VENTANA Y SU CONTENIDO
                  return AlertDialog(
                    scrollable: true,
                    content: SizedBox(
                      child: Form(
                        key: formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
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
                            title: titleController.text.trim(),
                            description: descriptionController.text.trim(),
                            isCompleted: false,
                          );

                          // Usamos el metodo para guardar la tarea nueva y actualizar la interfaz
                          final saved = await addTask(task);
                          if (!mounted || !context.mounted || !saved) return;
                          titleController.clear();
                          descriptionController.clear();
                          Navigator.pop(context);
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
