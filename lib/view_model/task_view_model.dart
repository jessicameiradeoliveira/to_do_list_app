import 'package:mobx/mobx.dart';
import '../models/task_model.dart';
import '../repositories/task_repository.dart';

part 'task_view_model.g.dart';

class TaskViewModel = _TaskViewModel with _$TaskViewModel;

abstract class _TaskViewModel with Store {
  final TaskRepository taskRepository;
  _TaskViewModel({required this.taskRepository});

  @observable
  ObservableList<TaskModel> tasks = ObservableList<TaskModel>();

  @observable
  DateTime selectedDate = DateTime.now();

  @computed
  List<TaskModel> get todayTasks => tasks.where((task) =>
  task.date.year == selectedDate.year &&
      task.date.month == selectedDate.month &&
      task.date.day == selectedDate.day
  ).toList();

  @action
  Future<void> startTask(String taskId) async {
    final index = tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      final task = tasks[index];
      final updated = task.copyWith(status: TaskStatus.inProgress);
      updateTask(updated);
    }
  }

  @action
  Future<void> loadTasks() async {
    final result = await taskRepository.getTasks();
    tasks.clear();
    tasks.addAll(result);
  }

  @action
  Future<void> createTask(TaskModel task) async {
    final newTask = await taskRepository.createTask(task);
    if (newTask != null) {
      tasks.add(newTask);
    }
  }

  @action
  Future<void> updateTask(TaskModel task) async {
    final updated = await taskRepository.updateTask(task);
    if (updated != null) {
      final index = tasks.indexWhere((t) => t.id == updated.id);
      if (index != -1) tasks[index] = updated;
    }
  }

  @action
  Future<void> deleteTask(String taskId) async {
    final success = await taskRepository.deleteTask(taskId);
    if (success) {
      tasks.removeWhere((t) => t.id == taskId);
    }
  }

  @action
  void selectDate(DateTime date) => selectedDate = date;

  @action
  void toggleTaskCheck(String taskId) {
    final index = tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      final task = tasks[index];
      final updated = task.copyWith(
        isChecked: !task.isChecked,
        status: !task.isChecked ? TaskStatus.completed : TaskStatus.created,
      );
      updateTask(updated);
    }
  }
}
