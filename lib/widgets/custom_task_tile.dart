// lib/widgets/custom_task_tile.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:abrar_oel/models/task.dart';
import 'package:abrar_oel/providers/task_provider.dart';
import 'package:abrar_oel/screens/task_detail_screen.dart';

class CustomTaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;

  const CustomTaskTile({
    super.key,
    required this.task,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        // 1. VIEW TASK FUNCTIONALITY
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TaskDetailScreen(task: task),
            ),
          );
        },
        leading: InkWell(
          onTap: onToggle,
          child: Icon(
            task.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
            color: task.isCompleted ? Colors.green : Colors.grey.shade600,
            size: 30,
          ),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            color: task.isCompleted ? Colors.grey : Colors.black87,
          ),
        ),
        // Displaying a snippet of the description
        subtitle: task.description.isNotEmpty
            ? Text(
                task.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis, // Truncates long text with "..."
                style: TextStyle(color: Colors.grey.shade600),
              )
            : null,
        // 2. DELETE TASK FUNCTIONALITY
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          tooltip: 'Delete Task',
          onPressed: () {
            // Defensive pattern: Requesting state mutation from provider
            Provider.of<TaskProvider>(context, listen: false).deleteTask(task.id);
            
            // UX Best Practice: Notify the user of the destructive action
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Task deleted successfully"),
                duration: Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        ),
      ),
    );
  }
}