import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);
    final bool passed = diff.isNegative;


    final Color cardColor = passed ? Colors.lightBlue.shade50 : Colors.green.shade50;
    final Color borderColor = passed ? Colors.lightBlue.shade200 : Colors.green.shade200;
    final Color stripeColor = passed ? Colors.blue : Colors.green;
    final IconData icon = passed ? Icons.check_circle_outline : Icons.schedule;
    final Color iconColor = passed ? Colors.blue : Colors.green;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: exam);
      },
      child: Card(
        elevation: 4,
        color: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 60,
                decoration: BoxDecoration(
                  color: stripeColor,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subject,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 16),
                        const SizedBox(width: 6),
                        Text(_formatDate(exam.dateTime)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 16),
                        const SizedBox(width: 6),
                        Text(_formatTime(exam.dateTime)),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(icon, color: iconColor, size: 28),
            ],
          ),
        ),
      ),
    );
  }

  String _two(int n) => n.toString().padLeft(2, '0');
  String _formatDate(DateTime dt) => '${_two(dt.day)}.${_two(dt.month)}.${dt.year}';
  String _formatTime(DateTime dt) => '${_two(dt.hour)}:${_two(dt.minute)}';
}
