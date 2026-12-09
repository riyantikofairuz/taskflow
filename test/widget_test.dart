import 'package:flutter_test/flutter_test.dart';

import 'package:taskflow/main.dart';

void main() {
  testWidgets('TaskFlowApp loads initial tasks and renders tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TaskFlowApp());

    expect(find.text('TaskFlow'), findsOneWidget);
    expect(find.text('Task List'), findsOneWidget);
    expect(find.text('Statistics'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    expect(find.text('Kerjakan Laporan Praktikum 05 Flutter'), findsOneWidget);
  });
}
