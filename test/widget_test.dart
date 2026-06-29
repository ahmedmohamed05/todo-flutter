import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:project/main.dart';

void main() {
  testWidgets('add a new category', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.add_circle_outline));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Errands');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Errands'), findsAtLeastNWidgets(1));
  });

  testWidgets('add, toggle, and delete a task', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'Write report');
    await tester.tap(find.text('Add Task'));
    await tester.pumpAndSettle();

    expect(find.text('Write report'), findsOneWidget);

    final taskTileForCheckbox = find.ancestor(
      of: find.text('Write report'),
      matching: find.byType(ListTile),
    );
    final checkbox = find.descendant(
      of: taskTileForCheckbox,
      matching: find.byType(Checkbox),
    );

    await tester.ensureVisible(checkbox);
    await tester.pumpAndSettle();
    await tester.tap(checkbox);
    await tester.pump();

    expect(tester.widget<Checkbox>(checkbox).value, isTrue);

    final taskTileForDelete = find.ancestor(
      of: find.text('Write report'),
      matching: find.byType(ListTile),
    );
    final deleteButton = find.descendant(
      of: taskTileForDelete,
      matching: find.byType(IconButton),
    );

    await tester.ensureVisible(deleteButton);
    await tester.pumpAndSettle();
    await tester.tap(deleteButton);
    await tester.pumpAndSettle();

    expect(find.text('Write report'), findsNothing);
  });
}
