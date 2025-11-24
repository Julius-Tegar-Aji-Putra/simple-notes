// filepath: d:\Code\PBP\Mobile\Flutter\todolist\lib\features\tasks\providers\task_provider.dart

import 'package:flutter/foundation.dart';
import '../models/task_model.dart';
import '../../../core/utils/date_utils.dart' as app_date_utils;

/// Task Provider - Central State Management for Tasks
class TaskProvider with ChangeNotifier {  // Private list of all tasks
  final List<Task> _tasks = [];

  // List of custom categories
  final List<String> _categories = ['Work', 'Personal', 'Shopping', 'Health', 'Other'];

  // Selected category filter (null = all categories)
  String? _selectedCategory;

  // Selected date for calendar view
  DateTime _selectedDate = DateTime.now();

  /// Constructor - Initialize with dummy data
  TaskProvider() {
    _initializeDummyData();
  }

  // ========== GETTERS ==========

  /// Get all tasks
  List<Task> get allTasks => List.unmodifiable(_tasks);

  /// Get tasks for today
  List<Task> get todayTasks {
    return _tasks
        .where((task) => app_date_utils.DateUtils.isToday(task.deadline))
        .toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  /// Get tasks for tomorrow
  List<Task> get tomorrowTasks {
    return _tasks
        .where((task) => app_date_utils.DateUtils.isTomorrow(task.deadline))
        .toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  /// Get tasks for a specific date
  List<Task> getTasksByDate(DateTime date) {
    return _tasks
        .where((task) => app_date_utils.DateUtils.isSameDay(task.deadline, date))
        .toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  /// Get tasks by category
  List<Task> getTasksByCategory(String category) {
    return _tasks
        .where((task) => task.category.toLowerCase() == category.toLowerCase())
        .toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  /// Get selected category
  String? get selectedCategory => _selectedCategory;

  /// Get selected date for calendar
  DateTime get selectedDate => _selectedDate;

  /// Get tasks for selected date
  List<Task> get selectedDateTasks => getTasksByDate(_selectedDate);
  /// Get all available categories
  List<String> get availableCategories {
    return List.unmodifiable(_categories);
  }

  /// Get task count by status
  int get completedTasksCount => _tasks.where((task) => task.isDone).length;
  int get pendingTasksCount => _tasks.where((task) => !task.isDone).length;

  // ========== CATEGORY MANAGEMENT ==========

  /// Add a new category
  void addCategory(String category) {
    if (category.trim().isEmpty) return;
    if (_categories.contains(category.trim())) return;
    
    _categories.add(category.trim());
    notifyListeners();
  }

  /// Edit/Rename a category
  void editCategory(String oldCategory, String newCategory) {
    if (newCategory.trim().isEmpty) return;
    if (_categories.contains(newCategory.trim()) && oldCategory != newCategory) return;
    
    final index = _categories.indexWhere((cat) => cat == oldCategory);
    if (index != -1) {
      _categories[index] = newCategory.trim();
      
      // Update all tasks with this category
      for (var i = 0; i < _tasks.length; i++) {
        if (_tasks[i].category == oldCategory) {
          _tasks[i] = _tasks[i].copyWith(category: newCategory.trim());
        }
      }
      
      notifyListeners();
    }
  }

  /// Delete a category
  void deleteCategory(String category) {
    // Don't allow deleting if it's the last category
    if (_categories.length <= 1) return;
    
    _categories.remove(category);
    
    // Move tasks to 'Other' category
    final defaultCategory = _categories.isNotEmpty ? _categories.first : 'Other';
    for (var i = 0; i < _tasks.length; i++) {
      if (_tasks[i].category == category) {
        _tasks[i] = _tasks[i].copyWith(category: defaultCategory);
      }
    }
    
    notifyListeners();
  }

  /// Check if category name is valid (not duplicate)
  bool isCategoryNameValid(String name, {String? excludeCategory}) {
    if (name.trim().isEmpty) return false;
    return !_categories.any((cat) => 
      cat.toLowerCase() == name.trim().toLowerCase() && 
      cat != excludeCategory
    );
  }

  /// Get task count for a specific category
  int getTaskCountByCategory(String category) {
    return _tasks.where((task) => task.category == category).length;
  }

  // ========== ACTIONS ==========

  /// Add a new task
  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  /// Edit/Update an existing task
  void editTask(String taskId, Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  /// Delete a task
  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  /// Toggle task completion status
  void toggleTaskStatus(String taskId) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(isDone: !_tasks[index].isDone);
      notifyListeners();
    }
  }

  /// Set category filter
  void setSelectedCategory(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  /// Set selected date for calendar
  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }
  /// Clear all completed tasks
  void clearCompletedTasks() {
    _tasks.removeWhere((task) => task.isDone);
    notifyListeners();
  }

  // ========== DUMMY DATA INITIALIZATION ==========

  void _initializeDummyData() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final nextWeek = today.add(const Duration(days: 7));

    _tasks.addAll([
      // Today's tasks
      Task(
        title: 'Team Meeting at 10 AM',
        category: 'Work',
        startDate: today.add(const Duration(hours: 9)),
        deadline: today.add(const Duration(hours: 10)),
        isDone: false,
      ),
      Task(
        title: 'Finish Flutter Project',
        category: 'Work',
        startDate: today.add(const Duration(hours: 8)),
        deadline: today.add(const Duration(hours: 16)),
        isDone: false,
      ),
      Task(
        title: 'Morning Workout',
        category: 'Health',
        startDate: today.add(const Duration(hours: 6)),
        deadline: today.add(const Duration(hours: 7)),
        isDone: true,
      ),
      Task(
        title: 'Buy Groceries',
        category: 'Shopping',
        startDate: today.add(const Duration(hours: 17)),
        deadline: today.add(const Duration(hours: 18)),
        isDone: false,
      ),

      // Tomorrow's tasks
      Task(
        title: 'Dentist Appointment',
        category: 'Health',
        startDate: tomorrow.add(const Duration(hours: 13, minutes: 30)),
        deadline: tomorrow.add(const Duration(hours: 14)),
        isDone: false,
      ),
      Task(
        title: 'Code Review Session',
        category: 'Work',
        startDate: tomorrow.add(const Duration(hours: 10)),
        deadline: tomorrow.add(const Duration(hours: 11)),
        isDone: false,
      ),
      Task(
        title: 'Call Mom',
        category: 'Personal',
        startDate: tomorrow.add(const Duration(hours: 18)),
        deadline: tomorrow.add(const Duration(hours: 19)),
        isDone: false,
      ),

      // Next week tasks
      Task(
        title: 'Project Presentation',
        category: 'Work',
        startDate: nextWeek.add(const Duration(hours: 9)),
        deadline: nextWeek.add(const Duration(hours: 10)),
        isDone: false,
      ),
      Task(
        title: 'Buy Birthday Gift',
        category: 'Shopping',
        startDate: nextWeek.add(const Duration(hours: 14)),
        deadline: nextWeek.add(const Duration(hours: 15)),
        isDone: false,
      ),
      Task(
        title: 'Yoga Class',
        category: 'Health',
        startDate: nextWeek.add(const Duration(hours: 6)),
        deadline: nextWeek.add(const Duration(hours: 7)),
        isDone: false,
      ),
      Task(
        title: 'Read New Book',
        category: 'Personal',
        startDate: nextWeek.add(const Duration(hours: 19)),
        deadline: nextWeek.add(const Duration(hours: 20)),
        isDone: false,
      ),
    ]);
  }
}
