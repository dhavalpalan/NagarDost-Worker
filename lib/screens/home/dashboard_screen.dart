import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/task_provider.dart';
import '../tasks/task_form_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome, Worker 👋",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildStatCard("Total Tasks", taskProvider.tasks.length.toString(), Colors.blue),
                const SizedBox(width: 12),
                _buildStatCard(
                    "Completed",
                    taskProvider.getTasksByStatus("Completed").length.toString(),
                    Colors.green),
                const SizedBox(width: 12),
                _buildStatCard(
                    "Waiting",
                    taskProvider.getTasksByStatus("Waiting for Approval").length.toString(),
                    Colors.orange),
              ],
            ),
            const SizedBox(height: 24),
            Text("Recent Tasks", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ...taskProvider.tasks.map((task) => _buildRecentTask(context, task)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String count, Color color) {
    return Expanded(
      child: Container(
        height: 100, // same height for all cards
        margin: const EdgeInsets.symmetric(vertical: 4), // optional spacing
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center( // centers content both vertically and horizontally
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                count,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildRecentTask(BuildContext context, Task task) {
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
  }
}
