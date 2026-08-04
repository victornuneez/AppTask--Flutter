import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskCard
    extends
        StatelessWidget {
  final Task task;
  // VoidCallBack es un tipo definido por flutter/dart para representar una funcion que no recibe parametros y no devuelve ningun valor.
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onDelete,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Card(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            task.title,
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(
              Icons.delete,
            ),
          ),
        ],
      ),
    );
  }
}
