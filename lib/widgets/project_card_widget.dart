

// Helper widget untuk status tag (On Progress, Completed)
import 'package:flutter/material.dart';

class StatusTag extends StatelessWidget {
  final String text;
  final Color color;
  const StatusTag({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String statusTitle;
  final String projectTitle;
  final String dateRange;
  final String status;
  final bool hasNotification;
  final VoidCallback onTap;

  const ProjectCard({
    super.key,
    required this.statusTitle,
    required this.projectTitle,
    required this.dateRange,
    required this.status,
    this.hasNotification = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 10,
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  statusTitle,
                  style: const TextStyle(color: Color(0xFFE57905), fontWeight: FontWeight.bold),
                ),
                if (hasNotification)
                  const SizedBox(width: 8),
                if (hasNotification)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE57905),
                      shape: BoxShape.circle,
                    ),
                    child: const Text('1', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              projectTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  dateRange,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const Spacer(),
                if (status == 'On Progress')
                  const StatusTag(text: 'On Progress', color: Colors.blue),
                if (status == 'Completed')
                  const StatusTag(text: 'Completed', color: Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }
}