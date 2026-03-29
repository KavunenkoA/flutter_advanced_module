import 'package:flutter/material.dart';
import 'services/settings_service.dart';
import 'services/task_database.dart';

void main() async {
  // Важливо для ініціалізації БД перед запуском додатка
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Перевірка Модуля 2')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () async {
                  final settings = SettingsService();
                  await settings.saveTheme(true);
                  print("Тему збережено!");
                },
                child: const Text('Тест SharedPreferences'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final db = TaskDatabase();
                  await db.initDb();
                  await db.addTask('Тестова задача');
                  final tasks = await db.getAllTasks();
                  print("Задачі в БД: $tasks");
                },
                child: const Text('Тест SQLite'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}