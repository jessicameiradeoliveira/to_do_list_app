import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../view_model/task_view_model.dart';
import '../models/task_model.dart';
import '../core/theme/app_theme.dart';

class StatusPage extends StatelessWidget {
  final TaskViewModel taskViewModel;

  const StatusPage({super.key, required this.taskViewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Status das Tarefas'),
        backgroundColor: AppTheme.coffeeBrown,
        foregroundColor: AppTheme.warmWhite,
      ),
      body: Observer(
        builder: (_) {
          final tasks = taskViewModel.tasks;

          return DefaultTabController(
            length: 3,
            child: Column(
              children: [
                Container(
                  color: AppTheme.beige.withOpacity(0.3),
                  child: const TabBar(
                    tabs: [
                      Tab(text: 'Criadas'),
                      Tab(text: 'Em progresso'),
                      Tab(text: 'Concluídas'),
                    ],
                    labelColor: AppTheme.coffeeBrown,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: AppTheme.coffeeBrown,
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildTaskListByStatus(tasks, TaskStatus.created),
                      _buildTaskListByStatus(tasks, TaskStatus.inProgress),
                      _buildTaskListByStatus(tasks, TaskStatus.completed),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTaskListByStatus(List<TaskModel> tasks, TaskStatus status) {
    final filteredTasks = tasks.where((task) => task.status == status).toList();

    if (filteredTasks.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 64, color: AppTheme.coffeeLight),
            SizedBox(height: 16),
            Text(
              'Nenhuma tarefa com esse status',
              style: TextStyle(color: AppTheme.coffeeLight, fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredTasks.length,
      itemBuilder: (context, index) {
        final task = filteredTasks[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.darkBrown,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Data: ${DateFormat('dd/MM/yyyy').format(task.date)}',
                  style: const TextStyle(color: AppTheme.coffeeLight, fontSize: 12),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}