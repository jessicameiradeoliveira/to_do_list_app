import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:task_list_app/view_model/task_view_model.dart';
import 'package:task_list_app/views/home_page.dart';
import 'package:task_list_app/views/status_page.dart';
import 'core/theme/app_theme.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TaskViewModel taskViewModel = GetIt.instance<TaskViewModel>();

  final bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    taskViewModel.loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To do List App',
      theme: _isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: _buildMainApp(),
    );
  }

  Widget _buildMainApp() {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: TabBarView(
          children: [
            HomePage(taskViewModel: taskViewModel),
            StatusPage(taskViewModel: taskViewModel),
          ],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.calendar_today), text: 'Calendário'),
              Tab(icon: Icon(Icons.dashboard), text: 'Status'),
            ],
            labelColor: AppTheme.coffeeBrown,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppTheme.coffeeBrown,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
      ),
    );
  }
}