import 'package:innov/shared/components/project/metrics.dart';
import 'package:flutter/material.dart';

class ProjectDetailCard extends StatelessWidget {
  final String name;
  final double progress;
  final int constructions;
  final int tasks;
  final int reservesOpen;
  final int reservesClosed;
  final String status;
  final String budget;
  final int providers;

  const ProjectDetailCard({
    super.key,
    required this.name,
    required this.progress,
    required this.constructions,
    required this.tasks,
    required this.reservesOpen,
    required this.reservesClosed,
    required this.status,
    required this.budget,
    required this.providers,
  });

  Color get statusColor {
    switch (status) {
      case 'Livré':
        return Colors.green;
      case 'En cours':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               Expanded(child:  Text(
                 name,
                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
               ),),
                Chip(
                  label: Text(status),
                  backgroundColor: statusColor.withOpacity(0.15),
                  labelStyle: TextStyle(color: statusColor),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Progress
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 12),
                Text('${(progress * 100).toInt()}%'),
              ],
            ),

            const SizedBox(height: 16),
            Row(children: [
              MetricComponenent(icon: Icons.apartment, label: 'Constructions', value: constructions.toString()),
              MetricComponenent(icon: Icons.task_alt, label: 'Tâches', value: tasks.toString()),

            ],),
            Row(children: [
              MetricComponenent(icon: Icons.report_problem, label: 'Réserves ouvertes', value: reservesOpen.toString()),
              MetricComponenent(icon: Icons.check_circle, label: 'Réserves fermées', value: reservesClosed.toString()),

            ],),
            Row(children: [
              MetricComponenent(icon: Icons.euro, label: 'Budget', value: budget),
              MetricComponenent(icon: Icons.people, label: 'Prestataires', value: providers.toString()),

            ],),

            // Metrics
            Wrap(
              spacing: 16,
              runSpacing: 12,
              children: [
              ],
            ),
          ],
        ),
      ),
    );
  }
}
