import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_list_app/repositories/task_repository.dart';
import 'app.dart';
import 'view_model/task_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const MyApp());
}

Future<void> setupLocator() async {
  final getIt = GetIt.instance;

  final prefs = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(prefs);

  getIt.registerSingleton<http.Client>(http.Client());

  getIt.registerLazySingleton(() => TaskRepository(prefs: getIt()));

  getIt.registerLazySingleton(() => TaskViewModel(taskRepository: getIt()));
}