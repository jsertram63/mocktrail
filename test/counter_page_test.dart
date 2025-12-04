import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail_tuto/counter_page.dart';

void main() {
  // TEST 1 : Vérifier l'état initial
  testWidgets('affiche le compteur à 0 au démarrage', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CounterPage(),
      ),
    );

    expect(find.text('0'), findsOneWidget);
  });

  // TEST 2 : Vérifier l'interaction
  testWidgets('incrémente le compteur quand on appuie sur le bouton', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CounterPage(),
      ),
    );

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump(); // Important : rafraîchir après le tap !

    expect(find.text('1'), findsOneWidget);
    expect(find.text('0'), findsNothing);
  });
}