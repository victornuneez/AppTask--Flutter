import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskStorage {
  // Future indica que esta funcion realiza una operacion asincrona.
  // Funcion que transforma las tareas a un formato que pueda guardarse en SharedPreference.
  Future<
    void
  >
  saveTasks(
    List<
      Task
    >
    tasks,
  ) async {
    // Obtenemos la referencia al objeto que nos permitira acceder al almacenamiento local.
    final prefs = await SharedPreferences.getInstance();

    // Recorre cada tarea, convierte cada una a una estructura de datos Map con el metodo toMap() y los guarda en una nueva lista.
    final taskMap = tasks
        .map(
          (
            task,
          ) => task.toMap(),
        )
        .toList();

    // Convierte la lista Map en una lista de Strings que se puede guardar en sharedPreference.
    final tasksJson = jsonEncode(
      taskMap,
    );

    // Guarda como String la lista completa de tareas
    await prefs.setString(
      'tasks',
      tasksJson,
    );
  }

  // Esta funcion asincrona devolvera una lista de objetos Tasks
  Future<
    List<
      Task
    >
  >
  getTasks() async {
    final prefs = await SharedPreferences.getInstance();

    // Obtenemos todas las tareas mediante la clave tasks.
    final tasksJson = prefs.getString(
      'tasks',
    );

    // Validamos el caso el caso de que no tengamos ninguna tarea guardada aun, en ese caso devolvemos una lista vacia.
    if (tasksJson ==
        null) {
      return [];
    }

    // Obtenemos una lista de tareas de tipo Map.
    final List<
      dynamic
    >
    tasksMap = jsonDecode(
      tasksJson,
    );

    // Obtenemos de vuelta una lista de objetos de tipo Task
    final List<
      Task
    >
    tasks = tasksMap
        .map(
          (
            taskMap,
          ) => Task.fromMap(
            taskMap,
          ),
        )
        .toList();

    return tasks;
  }
}
