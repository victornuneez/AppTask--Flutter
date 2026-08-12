import '../models/task.dart';


class OrderTaskList {
  
List<Task> orderList(List<Task> tasks){
  tasks.sort((a,b) {
    int aValue;
    int bValue;

    if(a.isCompleted == false) {
      aValue = 0;
    } else {
      aValue = 1;
    }

    if (b.isCompleted == false) {
        bValue = 0;
      } else {
          bValue = 1;
        }

    return aValue.compareTo(bValue);
  });
  return tasks; 
}

}