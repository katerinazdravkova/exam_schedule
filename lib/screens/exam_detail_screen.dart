import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final color = isPast ? Colors.grey : Colors.indigo;

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _detailRow(Icons.menu_book, 'Предмет', exam.subjectName, color),
                    const Divider(height: 24),
                    _detailRow(Icons.calendar_today, 'Датум', exam.formattedDate, color),
                    const Divider(height: 24),
                    _detailRow(Icons.access_time, 'Време', exam.formattedTime, color),
                    const Divider(height: 24),
                    _detailRow(Icons.location_on, 'Простории', exam.roomsText, color),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: isPast ? Colors.grey.shade200 : Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.hourglass_bottom, color: color, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Преостанато време'),
                          const SizedBox(height: 4),
                          Text(
                            exam.timeRemaining,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ],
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

  Widget _detailRow(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ],
    );
  }
}
