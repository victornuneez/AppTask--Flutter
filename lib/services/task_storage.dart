import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

// Clase que centraliza la logica de guardar tareas y recuperar tareas del almacenamiento local.
class TaskStorage {
  //Esta funcion asincrona conversiona a Json  la lista de objetos Task para almacenarlo en el dispostivo local.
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
    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setString(
      'tasks',
      tasksJson,
    );
    if (!saved) throw StateError('No se pudieron guardar las tareas');
  }

  // -------------------------------------------------------------------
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

    // Validamos que no tengamos ninguna tarea guardada aun, en ese caso devolvemos una lista vacia.
    if (tasksJson ==
        null) {
      return [];
    }

    // Conversionamos el JSON a una lista de tareas de tipo Map.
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
