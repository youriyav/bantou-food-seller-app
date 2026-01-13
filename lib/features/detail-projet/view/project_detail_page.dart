import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProjectDetailsView extends StatelessWidget {
  final String projectId;
  const ProjectDetailsView({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    // Sample tasks
    final tasks = [
      {'title': 'Design UI', 'status': 'In Progress'},
      {'title': 'Setup Backend', 'status': 'Pending'},
      {'title': 'Write Tests', 'status': 'Completed'},
      {'title': 'Deploy App', 'status': 'Pending'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Project $projectId'),
        backgroundColor: Colors.indigo,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project header card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              color: Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.folder, size: 40, color: Colors.indigo),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Project $projectId',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Active project tasks and status',
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              'Tasks',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Task list
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  Color statusColor;

                  switch (task['status']) {
                    case 'Completed':
                      statusColor = Colors.green;
                      break;
                    case 'In Progress':
                      statusColor = Colors.orange;
                      break;
                    default:
                      statusColor = Colors.grey;
                  }

                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: Icon(
                        task['status'] == 'Completed'
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        color: statusColor,
                      ),
                      title: Text(task['title']!),
                      subtitle: Text(task['status']!, style: TextStyle(color: statusColor)),
                      trailing: Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        // You can navigate to task detail page here
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
