import 'package:flutter/material.dart';

class Task {
  String title;
  String description;
  String location;
  String status; // Assigned, Waiting for Approval, Completed

  Task({
    required this.title,
    required this.description,
    required this.location,
    required this.status,
  });
}

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [
    Task(
      title: "Fix street light",
      description: "Replace broken bulb near the main road.",
      location: "Ward 5, Main Road",
      status: "Assigned",
    ),
    Task(
      title: "Clean drainage",
      description: "Clear blockage in front of the market.",
      location: "Market Street",
      status: "Completed",
    ),
    Task(
      title: "Repair water pipe",
      description: "Fix leaking underground pipe near school.",
      location: "School Road",
      status: "Assigned",
    ),
  ];

  List<Task> get tasks => _tasks;

  List<Task> getTasksByStatus(String status) {
    return _tasks.where((t) => t.status == status).toList();
  }

  void updateStatus(Task task, String newStatus) {
    task.status = newStatus;
    notifyListeners();
  }
}
