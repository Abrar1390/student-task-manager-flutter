// lib/providers/task_provider.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = true;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;

  // Called when the app starts
  Future<void> initializeTasks() async {
    _isLoading = true;
    notifyListeners();

    await _loadFromPrefs(); // READ FROM DISK

    _isLoading = false;
    notifyListeners();
  }

  // --- DISK OPERATIONS ---
  
  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksJson = prefs.getString('abrar_tasks');
    
    if (tasksJson != null) {
      final List<dynamic> decoded = json.decode(tasksJson);
      _tasks = decoded.map((item) => Task.fromMap(item)).toList();
    }
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(_tasks.map((t) => t.toMap()).toList());
    await prefs.setString('abrar_tasks', encoded); // WRITE TO DISK
  }

  // --- STATE MUTATORS ---

  void addTask(String title, String description) {
    final newTask = Task(
      id: DateTime.now().toString(), 
      title: title,
      description: description,
    );
    _tasks.add(newTask);
    _saveToPrefs(); // Save on Add
    notifyListeners();
  }

  void toggleTaskStatus(String id) {
    final taskIndex = _tasks.indexWhere((t) => t.id == id);
    if (taskIndex != -1) {
      _tasks[taskIndex].isCompleted = !_tasks[taskIndex].isCompleted;
      _saveToPrefs(); // Save on Update
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveToPrefs(); // Save on Delete
    notifyListeners();
  }
}