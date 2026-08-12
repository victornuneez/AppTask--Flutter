import '../models/task.dart';

class TotalTask {

  String totalTask(List<Task> tasks) {
    return tasks.length.toString();
  }

  String taskIncompleted(List<Task> tasks) {
    return tasks.where((task) => !task.isCompleted).length.toString();
  }
  String taskCompleted(List<Task> tasks) {
    return tasks.where((task) => task.isCompleted).length.toString();
  }
}