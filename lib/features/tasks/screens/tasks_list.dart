import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';
import 'task_form.dart';

class TasksListScreen extends StatefulWidget {
  const TasksListScreen({super.key});

  @override
  State<TasksListScreen> createState() => _TasksListScreenState();
}

class _TasksListScreenState extends State<TasksListScreen> {
  final List<Task> _tasks = [
    Task(
      title: 'Task with an image',
      description: 'This is a sample task.',
      creationDate: DateTime.now(),
      imageUrl: 'https://picsum.photos/250?image=9', // A sample image URL
    )
  ];

  void _addTask(Task task) {
    setState(() {
      _tasks.add(task);
    });
  }

  void _updateTask(int index, Task task) {
    setState(() {
      _tasks[index] = task;
    });
  }

  void _toggleTaskStatus(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  void _deleteTask(int index) {
    final Task deletedTask = _tasks[index];
    final int deletedTaskIndex = index;
    setState(() {
      _tasks.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Task deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _tasks.insert(deletedTaskIndex, deletedTask);
            });
          },
        ),
      ),
    );
  }

  void _navigateToFormScreen({Task? task, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskFormScreen(task: task),
      ),
    );

    if (result != null && result is Task) {
      if (index != null) {
        _updateTask(index, result);
      } else {
        _addTask(result);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks '),
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return Dismissible(
            key: ObjectKey(task),
            onDismissed: (direction) {
              _deleteTask(index);
            },
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20.0),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: ListTile(
              onTap: () => _navigateToFormScreen(task: task, index: index),
              leading: Checkbox(
                value: task.isDone,
                onChanged: (bool? value) {
                  _toggleTaskStatus(index);
                },
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  decoration: task.isDone ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                  'Created: ${task.creationDate.toLocal().toString().substring(0, 16)}'),
              trailing: task.imageUrl != null && task.imageUrl!.isNotEmpty
                  ? SizedBox(
                      width: 50,
                      height: 50,
                      child: CachedNetworkImage(
                        imageUrl: task.imageUrl!,
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                        fit: BoxFit.cover,
                      ),
                    )
                  : null,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToFormScreen(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
