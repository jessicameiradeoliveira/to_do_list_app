import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/task_model.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final Function(TaskModel) onUpdate;
  final Function(String) onDelete;
  final VoidCallback onToggleCheck;
  final VoidCallback onStart;
  final VoidCallback onEdit;

  const TaskCard({
    super.key,
    required this.task,
    required this.onUpdate,
    required this.onDelete,
    required this.onToggleCheck,
    required this.onStart,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  value: task.isChecked,
                  onChanged: (_) => onToggleCheck(),
                  activeColor: AppTheme.coffeeBrown,
                ),
                Expanded(
                  child: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.isChecked ? TextDecoration.lineThrough : null,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: task.isChecked ? Colors.grey : AppTheme.darkBrown,
                    ),
                  ),
                ),
                _buildStatusChip(),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (task.status == TaskStatus.created && !task.isChecked)
                  ElevatedButton(
                    onPressed: onStart,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.coffeeBrown,
                      foregroundColor: AppTheme.warmWhite,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      minimumSize: const Size(0, 32),
                    ),
                    child: const Text('Começar', style: TextStyle(fontSize: 12)),
                  )
                else
                  const SizedBox(),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, size: 20, color: AppTheme.coffeeLight),
                      onPressed: onEdit,
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, size: 20, color: AppTheme.coffeeLight),
                      onPressed: () => _showDeleteConfirmation(context),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    String label;
    Color bgColor;
    Color textColor;

    switch (task.status) {
      case TaskStatus.created:
        label = 'Criada';
        bgColor = AppTheme.beige;
        textColor = AppTheme.coffeeBrown;
        break;
      case TaskStatus.inProgress:
        label = 'Em Progresso';
        bgColor = AppTheme.coffeeLight;
        textColor = AppTheme.warmWhite;
        break;
      case TaskStatus.completed:
        label = 'Finalizada';
        bgColor = AppTheme.coffeeBrown;
        textColor = AppTheme.warmWhite;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(8)),
      child: Text(
        label,
        style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Tarefa'),
        content: const Text('Tem certeza que deseja excluir?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onDelete(task.id);
            },
            child: const Text('Excluir', style: TextStyle(color: AppTheme.coffeeBrown)),
          ),
        ],
      ),
    );
  }
}