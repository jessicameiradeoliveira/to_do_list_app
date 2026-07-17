// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_view_model.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TaskViewModel on _TaskViewModel, Store {
  Computed<List<TaskModel>>? _$todayTasksComputed;

  @override
  List<TaskModel> get todayTasks => (_$todayTasksComputed ??=
          Computed<List<TaskModel>>(() => super.todayTasks,
              name: '_TaskViewModel.todayTasks'))
      .value;

  late final _$tasksAtom = Atom(name: '_TaskViewModel.tasks', context: context);

  @override
  ObservableList<TaskModel> get tasks {
    _$tasksAtom.reportRead();
    return super.tasks;
  }

  @override
  set tasks(ObservableList<TaskModel> value) {
    _$tasksAtom.reportWrite(value, super.tasks, () {
      super.tasks = value;
    });
  }

  late final _$selectedDateAtom =
      Atom(name: '_TaskViewModel.selectedDate', context: context);

  @override
  DateTime get selectedDate {
    _$selectedDateAtom.reportRead();
    return super.selectedDate;
  }

  @override
  set selectedDate(DateTime value) {
    _$selectedDateAtom.reportWrite(value, super.selectedDate, () {
      super.selectedDate = value;
    });
  }

  late final _$startTaskAsyncAction =
      AsyncAction('_TaskViewModel.startTask', context: context);

  @override
  Future<void> startTask(String taskId) {
    return _$startTaskAsyncAction.run(() => super.startTask(taskId));
  }

  late final _$loadTasksAsyncAction =
      AsyncAction('_TaskViewModel.loadTasks', context: context);

  @override
  Future<void> loadTasks() {
    return _$loadTasksAsyncAction.run(() => super.loadTasks());
  }

  late final _$createTaskAsyncAction =
      AsyncAction('_TaskViewModel.createTask', context: context);

  @override
  Future<void> createTask(TaskModel task) {
    return _$createTaskAsyncAction.run(() => super.createTask(task));
  }

  late final _$updateTaskAsyncAction =
      AsyncAction('_TaskViewModel.updateTask', context: context);

  @override
  Future<void> updateTask(TaskModel task) {
    return _$updateTaskAsyncAction.run(() => super.updateTask(task));
  }

  late final _$deleteTaskAsyncAction =
      AsyncAction('_TaskViewModel.deleteTask', context: context);

  @override
  Future<void> deleteTask(String taskId) {
    return _$deleteTaskAsyncAction.run(() => super.deleteTask(taskId));
  }

  late final _$_TaskViewModelActionController =
      ActionController(name: '_TaskViewModel', context: context);

  @override
  void selectDate(DateTime date) {
    final _$actionInfo = _$_TaskViewModelActionController.startAction(
        name: '_TaskViewModel.selectDate');
    try {
      return super.selectDate(date);
    } finally {
      _$_TaskViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleTaskCheck(String taskId) {
    final _$actionInfo = _$_TaskViewModelActionController.startAction(
        name: '_TaskViewModel.toggleTaskCheck');
    try {
      return super.toggleTaskCheck(taskId);
    } finally {
      _$_TaskViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
tasks: ${tasks},
selectedDate: ${selectedDate},
todayTasks: ${todayTasks}
    ''';
  }
}
