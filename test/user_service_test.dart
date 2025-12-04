import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_tuto/user_repository.dart';
import 'package:mocktail_tuto/user_service.dart';

// 1. Créer le Mock
class MockUserRepository extends Mock implements UserRepository {}

void main() {
  // 2. Déclarer les variables
  late MockUserRepository mockRepository;
  late UserService userService;

  // 3. Initialiser avant chaque test
  setUp(() {
    mockRepository = MockUserRepository();
    userService = UserService(mockRepository);
  });

  test('getUserName retourne le nom de l\'utilisateur', () async {
    // 4. ARRANGE : définir le comportement du mock
    when(() => mockRepository.getUser(1)).thenAnswer(
      (_) async => User(id: 1, name: 'Julien'),
    );

    // 5. ACT : appeler la méthode à tester
    final result = await userService.getUserName(1);

    // 6. ASSERT : vérifier le résultat
    expect(result, 'Julien');
  });

  test('getUserName appelle bien getUser avec le bon id', () async {
    // ARRANGE
    when(() => mockRepository.getUser(42)).thenAnswer(
      (_) async => User(id: 42, name: 'Alice'),
    );

    // ACT
    await userService.getUserName(42);

    // ASSERT : vérifier que getUser(42) a été appelé exactement 1 fois
    verify(() => mockRepository.getUser(42)).called(1);
  });

  test('countUsers retourne le bon nombre d\'utilisateurs', () async {
    // ARRANGE
    when(() => mockRepository.getAllUsers()).thenAnswer(
      (_) async => [
        User(id: 1, name: 'Julien'),
        User(id: 2, name: 'Alice'),
        User(id: 3, name: 'Bob'),
      ],
    );

    // ACT
    final result = await userService.countUsers();

    // ASSERT
    expect(result, 3);
    verify(() => mockRepository.getAllUsers()).called(1);
  });
    test('getUserName lance une exception si le repository échoue', () async {
    // ARRANGE : le mock lance une exception
    when(() => mockRepository.getUser(1)).thenThrow(
      Exception('Erreur serveur'),
    );

    // ACT & ASSERT : on vérifie que l'exception est bien propagée
    expect(
      () => userService.getUserName(1),
      throwsA(isA<Exception>()),
    );
  });
}