import 'package:flutter/foundation.dart';

// Класс для представления задачи
class Task {
  String title;
  String? description;
  bool isDone;
  final DateTime creationDate;

  Task({
    required this.title,
    this.description,
    this.isDone = false,
    required this.creationDate,
  });
}
