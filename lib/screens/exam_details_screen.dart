
import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final difference = exam.dateTime.difference(DateTime.now());
    final isPast = difference.isNegative;

    final remainingTime = isPast
        ? 'Испитот е поминат'
        : '${difference.inDays} дена, ${difference.inHours % 24} часа';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                Icons.school,
                size: 70,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                exam.subjectName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.indigo),
              title: const Text('Датум'),
              subtitle: Text(
                '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.access_time, color: Colors.indigo),
              title: const Text('Време'),
              subtitle: Text(
                '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.meeting_room, color: Colors.indigo),
              title: const Text('Простории'),
              subtitle: Text(exam.rooms.join(', ')),
            ),
            const Divider(),
            const SizedBox(height: 15),
            Card(
              color: isPast
                  ? Colors.grey.shade200
                  : Colors.lightBlue.shade50,
              child: ListTile(
                leading: Icon(
                  Icons.hourglass_bottom,
                  color: isPast ? Colors.grey : Colors.indigo,
                ),
                title: const Text('Преостанато време'),
                subtitle: Text(
                  remainingTime,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
