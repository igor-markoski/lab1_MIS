import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = [
      Exam(
        subject: 'Мобилни информациски системи',
        dateTime: DateTime(2027, 1, 20, 9, 0),
        rooms: ['Лаб 138', 'Лаб 200АБ'],
      ),
      Exam(
        subject: 'Веб програмирање',
        dateTime: DateTime(2027, 1, 15, 12, 30),
        rooms: ['Лаб 215', 'Лаб 3'],
      ),
      Exam(
        subject: 'Бази на податоци',
        dateTime: DateTime(2026, 11, 10, 10, 0),
        rooms: ['Б1', 'Б2'],
      ),
      Exam(
        subject: 'Оперативни системи',
        dateTime: DateTime(2027, 1, 25, 8, 0),
        rooms: ['Амф. ФИНКИ'],
      ),
      Exam(
        subject: 'Компјутерски мрежи',
        dateTime: DateTime(2026, 12, 5, 14, 0),
        rooms: ['Лаб 117', 'Лаб 138'],
      ),
      Exam(
        subject: 'Дискретна математика',
        dateTime: DateTime(2026, 11, 20, 9, 30),
        rooms: ['223', '225'],
      ),
      Exam(
        subject: 'Алгоритми и податочни структури',
        dateTime: DateTime(2027, 1, 18, 11, 0),
        rooms: ['Лаб 2', 'Лаб 3'],
      ),
      Exam(
        subject: 'Софтверско инженерство',
        dateTime: DateTime(2027, 2, 2, 10, 0),
        rooms: ['Б3'],
      ),
      Exam(
        subject: 'Вештачка интелигенција',
        dateTime: DateTime(2026, 12, 18, 13, 0),
        rooms: ['Лаб 200В', 'Лаб 215'],
      ),
      Exam(
        subject: 'Објектно ориентирано програмирање',
        dateTime: DateTime(2026, 12, 1, 8, 30),
        rooms: ['Амф. ТМФ'],
      ),
      Exam(
        subject: 'Веројатност и статистика',
        dateTime: DateTime(2027, 1, 28, 15, 0),
        rooms: ['223', 'Б2'],
      ),
      Exam(
        subject: 'Интернет технологии',
        dateTime: DateTime(2027, 2, 5, 9, 0),
        rooms: ['Лаб 117'],
      ),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 233003'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(
            exam: exams[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetailScreen(exam: exams[index]),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            heightFactor: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.school, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    'Вкупно испити: ${exams.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
