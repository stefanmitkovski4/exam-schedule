
import 'package:flutter_test/flutter_test.dart';
import 'package:exam_schedule/main.dart';

void main() {
  testWidgets('Exam schedule app displays exam list', (WidgetTester tester) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.text('Распоред за испити - 236088'), findsOneWidget);
    expect(find.text('Напредно програмирање'), findsOneWidget);
    expect(find.text('Вкупно испити: 10'), findsOneWidget);
  });
}
