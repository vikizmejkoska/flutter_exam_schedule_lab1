import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  const ExamDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);
    final bool passed = diff.isNegative;


    final Color cardColor = passed ? Colors.lightBlue.shade50 : Colors.green.shade50;
    final Color iconColor = passed ? Colors.blue : Colors.green;
    final IconData icon = passed ? Icons.check_circle_outline : Icons.schedule;

    final durationText = _formatDiff(diff);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blue.shade100,
        title: Text(
          exam.subject,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow(Icons.calendar_today, _formatDate(exam.dateTime)),
                    const SizedBox(height: 8),
                    _infoRow(Icons.access_time, _formatTime(exam.dateTime)),
                    const SizedBox(height: 8),
                    _infoRow(Icons.room, exam.rooms.join(', ')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),


            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(icon, color: iconColor, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        passed
                            ? 'Испитот е поминат пред $durationText.'
                            : 'Преостанува уште $durationText до испитот.',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.black54),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ],
    );
  }

  String _two(int n) => n.toString().padLeft(2, '0');
  String _formatDate(DateTime dt) =>
      '${_two(dt.day)}.${_two(dt.month)}.${dt.year}';
  String _formatTime(DateTime dt) =>
      '${_two(dt.hour)}:${_two(dt.minute)}';
  String _formatDiff(Duration d) {
    final Duration x = d.isNegative ? d.abs() : d;
    final days = x.inDays;
    final hours = x.inHours - days * 24;
    return '$days дена и $hours часа';
  }
}
