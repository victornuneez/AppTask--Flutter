import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';

// Widget reutilizable que representa visualmente una tarea.
class TaskCard extends StatelessWidget {
  final Task task;
  final bool enabled;
  final Future<bool> Function(Task) onDelete;
  final void Function(Task) onTap;
  final Future<bool> Function(Task, Task) onEdit;
  final Future<bool> Function(Task, bool) onUpdateIsCompleted;

  const TaskCard({
    super.key,
    required this.task,
    this.enabled = true,
    required this.onDelete,
    required this.onTap,
    required this.onEdit,
    required this.onUpdateIsCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(task),
      child: Card(
        color: task.isCompleted ? Colors.lightGreen : AppColors.card,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Checkbox(
                value: task.isCompleted,
                onChanged: enabled ? (value) {
                  if (value != null) onUpdateIsCompleted(task, value);
                } : null,
              ),
              IconButton(
                tooltip: 'Editar',
                onPressed: enabled ? () => showDialog<void>(
                  context: context,
                  builder: (_) => _EditTaskDialog(task: task, onEdit: onEdit),
                ) : null,
                icon: Icon(Icons.edit, color: AppColors.secondary),
              ),
              IconButton(
                tooltip: 'Eliminar',
                onPressed: enabled ? () { onDelete(task); } : null,
                icon: Icon(Icons.delete, color: AppColors.secondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// El diálogo posee sus propios controladores y conserva el estado completado.
class _EditTaskDialog extends StatefulWidget {
  final Task task;
  final Future<bool> Function(Task, Task) onEdit;

  const _EditTaskDialog({required this.task, required this.onEdit});

  @override
  State<_EditTaskDialog> createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends State<_EditTaskDialog> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController titleController;
  late final TextEditingController descriptionController;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.task.title);
    descriptionController = TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  String? validate(String? value) =>
      value == null || value.trim().isEmpty ? 'Campo requerido' : null;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      content: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: titleController,
              maxLength: 25,
              decoration: const InputDecoration(labelText: 'Titulo'),
              validator: validate,
            ),
            TextFormField(
              controller: descriptionController,
              maxLength: 31,
              decoration: const InputDecoration(labelText: 'Descripcion'),
              validator: validate,
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: saving ? null : () async {
            if (!formKey.currentState!.validate()) return;
            setState(() => saving = true);
            final saved = await widget.onEdit(widget.task, Task(
              title: titleController.text.trim(),
              description: descriptionController.text.trim(),
              isCompleted: widget.task.isCompleted,
            ));
            if (!mounted) return;
            if (saved) {
              Navigator.pop(context);
            } else {
              setState(() => saving = false);
            }
          },
          child: const Text('Guardar'),
        ),
        ElevatedButton(
          onPressed: saving ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
      ],
    );
  }
}
