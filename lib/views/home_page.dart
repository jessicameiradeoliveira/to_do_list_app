import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:table_calendar/table_calendar.dart';
import '../core/theme/app_theme.dart';
import '../models/task_model.dart';
import '../view_model/task_view_model.dart';
import 'task_form_dialog.dart';
import 'task_card.dart';

class HomePage extends StatelessWidget {
  final TaskViewModel taskViewModel;

  const HomePage({super.key, required this.taskViewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendário'),
        elevation: 0,
        backgroundColor: AppTheme.coffeeBrown,
        foregroundColor: AppTheme.warmWhite,
      ),
      body: Observer(
        builder: (_) {
          return Column(
            children: [
              _buildCalendar(context),
              _buildTaskList(context),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskForm(context),
        backgroundColor: AppTheme.coffeeBrown,
        foregroundColor: AppTheme.warmWhite,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCalendar(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: TableCalendar(
          firstDay: DateTime(2020),
          lastDay: DateTime(2030),
          focusedDay: taskViewModel.selectedDate,
          selectedDayPredicate: (day) {
            return isSameDay(taskViewModel.selectedDate, day);
          },
          onDaySelected: (selectedDay, focusedDay) {
            taskViewModel.selectDate(selectedDay);
          },
          calendarStyle: CalendarStyle(
            todayDecoration: BoxDecoration(
              color: AppTheme.coffeeLight.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            selectedDecoration: const BoxDecoration(
              color: AppTheme.coffeeBrown,
              shape: BoxShape.circle,
            ),
            weekendTextStyle: const TextStyle(color: Colors.redAccent),
          ),
          headerStyle: const HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            titleTextStyle: TextStyle(
              color: AppTheme.coffeeBrown,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          calendarBuilders: CalendarBuilders(
            markerBuilder: (context, date, events) {
              final hasTasks = taskViewModel.tasks.any((task) =>
              task.date.year == date.year &&
                  task.date.month == date.month &&
                  task.date.day == date.day
              );
              if (hasTasks) {
                return Positioned(
                  bottom: 4,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppTheme.coffeeBrown,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }
              return null;
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTaskList(BuildContext context) {
    final tasks = taskViewModel.todayTasks;
    return Expanded(
      child: tasks.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_note, size: 64, color: AppTheme.coffeeLight),
            SizedBox(height: 16),
            Text(
              'Nenhuma tarefa para esse dia',
              style: TextStyle(
                color: AppTheme.coffeeLight,
                fontSize: 16,
              ),
            ),
            Text(
              'Toque em + para criar uma',
              style: TextStyle(
                color: AppTheme.coffeeLight,
                fontSize: 14,
              ),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return TaskCard(
            task: task,
            onUpdate: (t) => taskViewModel.updateTask(t),
            onDelete: (id) => taskViewModel.deleteTask(id),
            onToggleCheck: () => taskViewModel.toggleTaskCheck(task.id),
            onStart: () => taskViewModel.startTask(task.id),
            onEdit: () => _showTaskForm(context, task: task),
          );
        },
      ),
    );
  }

  void _showTaskForm(BuildContext context, {TaskModel? task}) {
    showDialog(
      context: context,
      builder: (context) => TaskFormDialog(
        taskViewModel: taskViewModel,
        selectedDate: taskViewModel.selectedDate,
        existingTask: task,
      ),
    );
  }
}