import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/task_provider.dart';
import 'task_form_screen.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Tasks"),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.blue,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "Assigned"),
              Tab(text: "Waiting"),
              Tab(text: "Completed"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTaskList(context, taskProvider.getTasksByStatus("Assigned")),
            _buildTaskList(context, taskProvider.getTasksByStatus("Waiting for Approval")),
            _buildTaskList(context, taskProvider.getTasksByStatus("Completed")),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskList(BuildContext context, List<Task> tasks) {
    if (tasks.isEmpty) {
      return const Center(
          child: Text("No tasks here", style: TextStyle(color: Colors.grey)));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        Color statusColor = task.status == "Completed"
            ? Colors.green
            : task.status == "Waiting for Approval"
            ? Colors.orange
            : Colors.blue;

        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: statusColor.withOpacity(0.1),
              child: Icon(
                task.status == "Completed"
                    ? Icons.check
                    : task.status == "Waiting for Approval"
                    ? Icons.schedule
                    : Icons.assignment,
                color: statusColor,
              ),
            ),
            title: Text(task.title),
            subtitle: Text("Status: ${task.status}"),
            trailing: const Icon(Icons.chevron_right),
            onTap: task.status == "Assigned"
                ? () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TaskFormScreen(task: task)),
              );
            }
                : null,
          ),
        );
      },
    );
  }
}
