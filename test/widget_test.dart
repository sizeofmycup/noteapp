import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/main.dart';

void main() {
  testWidgets('Добавление и удаление заметки', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp());

    expect(find.text('Заметок пока нет'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Первая заметка');
    await tester.tap(find.text('Сохранить'));
    await tester.pump();

    expect(find.text('Первая заметка'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    expect(find.text('Заметок пока нет'), findsOneWidget);
  });
}
