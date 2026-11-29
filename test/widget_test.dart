import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:apptask_flutter/main.dart';
import 'package:apptask_flutter/models/task.dart';
import 'package:apptask_flutter/services/task_storage.dart';
import 'package:apptask_flutter/services/order_task_list.dart';

void main() {
  testWidgets('Inicio y navegación a tareas', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    expect(find.text('Mis tareas'), findsOneWidget);
    await tester.tap(find.text('Mis tareas'));
    await tester.pumpAndSettle();
    expect(find.text('Lista de Tareas'), findsOneWidget);
  });

  test('Guarda y recupera una tarea completada', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = TaskStorage();
    await storage.saveTasks([
      Task(title: 'SQL', description: 'Practicar consultas', isCompleted: true),
    ]);
    final tasks = await storage.getTasks();
    expect(tasks.single.title, 'SQL');
    expect(tasks.single.isCompleted, isTrue);
  });

  test('Ordena pendientes primero sin modificar la lista', () {
    final done = Task(title: 'A', description: 'A', isCompleted: true);
    final pending = Task(title: 'B', description: 'B', isCompleted: false);
    final tasks = [done, pending];
    expect(OrderTaskList().orderList(tasks), [pending, done]);
    expect(tasks, [done, pending]);
  });

  test('Rechaza una tarea con datos inválidos', () {
    expect(() => Task.fromMap({'title': 1}), throwsFormatException);
  });
}
