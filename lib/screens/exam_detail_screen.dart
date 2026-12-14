import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  String getTimeLeft() {
    final Duration diff = exam.dateTime.difference(DateTime.now());
    if (diff.isNegative) {
      return 'Испитот е поминат';
    }
    final int days = diff.inDays;
    final int hours = diff.inHours % 24;
    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    final bool passed = exam.isPassed;
    final String date =
        '${twoDigits(exam.dateTime.day)}.${twoDigits(exam.dateTime.month)}.${exam.dateTime.year}';
    final String time =
        '${twoDigits(exam.dateTime.hour)}:${twoDigits(exam.dateTime.minute)}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: passed ? Colors.grey.shade300 : Colors.lightGreen.shade100,
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subject,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: const Text('Датум'),
                  subtitle: Text(date),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time),
                  title: const Text('Време'),
                  subtitle: Text(time),
                ),
                ListTile(
                  leading: const Icon(Icons.meeting_room),
                  title: const Text('Простории'),
                  subtitle: Text(exam.rooms.join(', ')),
                ),
                ListTile(
                  leading: Icon(
                    passed ? Icons.check_circle : Icons.hourglass_bottom,
                    color: passed ? Colors.red : Colors.green.shade800,
                  ),
                  title: const Text('Преостанато време'),
                  subtitle: Text(
                    getTimeLeft(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
