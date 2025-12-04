import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_tuto/user_page.dart';
import 'package:mocktail_tuto/user_repository.dart';
import 'package:mocktail_tuto/user_service.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late MockUserRepository mockRepository;
  late UserService userService;

  setUp(() {
    mockRepository = MockUserRepository();
    userService = UserService(mockRepository);
  });

  testWidgets('affiche le nom de l\'utilisateur après chargement', (tester) async {
    // ARRANGE : stubber le repository
    when(() => mockRepository.getUser(1)).thenAnswer(
      (_) async => User(id: 1, name: 'Julien'),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: UserPage(userService: userService),
      ),
    );

    // Vérifier l'état initial
    expect(find.text('Bonjour Julien'), findsNothing);

    // ACT : appuyer sur le bouton
    await tester.tap(find.text('Charger utilisateur'));
    await tester.pumpAndSettle(); // Attendre que le Future se termine

    // ASSERT : le nom s'affiche
    expect(find.text('Bonjour Julien'), findsOneWidget);
  });
  testWidgets('affiche une erreur si le chargement échoue', (tester) async {
  // ARRANGE : le repository lance une exception
  when(() => mockRepository.getUser(1)).thenThrow(
    Exception('Erreur serveur'),
  );

  await tester.pumpWidget(
    MaterialApp(
      home: UserPage(userService: userService),
    ),
  );

  // ACT : appuyer sur le bouton
  await tester.tap(find.text('Charger utilisateur'));
  await tester.pumpAndSettle();
  

  // ASSERT : le message d'erreur s'affiche
  expect(find.text('Erreur de chargement'), findsOneWidget);
  expect(find.text('Bonjour Julien'), findsNothing);
});
}