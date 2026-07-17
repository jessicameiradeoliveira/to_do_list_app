import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../view_model/task_view_model.dart';
import '../core/theme/app_theme.dart';
import '../models/task_model.dart';

class TaskFormDialog extends StatefulWidget {
  final TaskViewModel taskViewModel;
  final DateTime selectedDate;
  final TaskModel? existingTask;

  const TaskFormDialog({super.key, required this.taskViewModel, required this.selectedDate, this.existingTask});

  @override
  State<TaskFormDialog> createState() => _TaskFormDialogState();
}

class _TaskFormDialogState extends State<TaskFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existingTask?.title);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.existingTask == null ? 'Nova Tarefa' : 'Editar Tarefa',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.coffeeBrown)),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Título da Tarefa',
                      hintText: 'Digite o nome da tarefa',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'O título é obrigatório';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
                      ElevatedButton(onPressed: _submitForm, child: const Text('Salvar')),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final task = TaskModel(
        id: widget.existingTask?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        date: widget.existingTask?.date ?? widget.selectedDate,
        status: widget.existingTask?.status ?? TaskStatus.created,
        isChecked: widget.existingTask?.isChecked ?? false,
      );

      if (widget.existingTask == null) {
        widget.taskViewModel.createTask(task);
      } else {
        widget.taskViewModel.updateTask(task);
      }
      Navigator.pop(context);
    }
  }
}