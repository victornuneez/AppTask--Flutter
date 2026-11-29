import '../models/task.dart';

// Conserva el orden dentro de cada grupo sin modificar la lista original.
class OrderTaskList {
  List<Task> orderList(List<Task> tasks) => [
    ...tasks.where((task) => !task.isCompleted),
    ...tasks.where((task) => task.isCompleted),
  ];
}
