import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final bool passed = exam.isPassed;
    final String date =
        '${twoDigits(exam.dateTime.day)}.${twoDigits(exam.dateTime.month)}.${exam.dateTime.year}';
    final String time =
        '${twoDigits(exam.dateTime.hour)}:${twoDigits(exam.dateTime.minute)}';

    return Card(
      color: passed ? Colors.grey.shade300 : Colors.lightGreen.shade100,
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.book,
                    color: passed ? Colors.grey.shade700 : Colors.green.shade800,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: passed ? Colors.grey.shade700 : Colors.black,
                      ),
                    ),
                  ),
                  if (passed)
                    const Text('Поминат', style: TextStyle(color: Colors.red))
                  else
                    Text('Претстои',
                        style: TextStyle(color: Colors.green.shade800)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 18),
                  const SizedBox(width: 6),
                  Text(date),
                  const SizedBox(width: 20),
                  const Icon(Icons.access_time, size: 18),
                  const SizedBox(width: 6),
                  Text(time),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.meeting_room, size: 18),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
