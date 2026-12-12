
import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(
      subjectName: 'Напредно програмирање',
      dateTime: DateTime(2026, 12, 5, 10, 0),
      rooms: ['АМФ 1', 'АМФ 2'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2027, 1, 18, 12, 0),
      rooms: ['Лаб 1'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2027, 1, 20, 9, 0),
      rooms: ['АМФ 3'],
    ),
    Exam(
      subjectName: 'Софтверско тестирање',
      dateTime: DateTime(2027, 1, 22, 11, 0),
      rooms: ['Лаб 2', 'Лаб 3'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2027, 1, 25, 10, 0),
      rooms: ['АМФ 1'],
    ),
    Exam(
      subjectName: 'Менаџмент информациски системи',
      dateTime: DateTime(2027, 1, 28, 13, 0),
      rooms: ['АМФ 2'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи',
      dateTime: DateTime(2027, 2, 2, 9, 0),
      rooms: ['Лаб 1'],
    ),
    Exam(
      subjectName: 'Алгоритми и податочни структури',
      dateTime: DateTime(2027, 2, 5, 12, 0),
      rooms: ['АМФ 3'],
    ),
    Exam(
      subjectName: 'Математика',
      dateTime: DateTime(2027, 2, 8, 10, 0),
      rooms: ['АМФ 1', 'АМФ 2'],
    ),
    Exam(
      subjectName: 'Дигитална електроника',
      dateTime: DateTime(2027, 2, 12, 11, 0),
      rooms: ['Лаб 2'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 236088'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];

                return ExamCard(exam: exam);
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.indigo,
            child: Center(
              child: Badge(
                label: Text('Вкупно испити: ${exams.length}'),
                backgroundColor: Colors.white,
                textColor: Colors.indigo,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
