import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_tuto/cart_repository.dart';
import 'package:mocktail_tuto/cart_service.dart';



class FakeCartItem extends Fake implements CartItem {}

class MockCartRepository extends Mock implements CartRepository {}

void main() {

   setUpAll(() {
    registerFallbackValue(FakeCartItem());
  });

  late MockCartRepository mockRepository;
  late CartService cartService;

  setUp(() {
    mockRepository = MockCartRepository();
    cartService = CartService(mockRepository);
  });

  test('getTotal',() async {
    when(() => mockRepository.getItems()).thenAnswer(
      (_) async => [
        CartItem(id: 1, name: "tournevis", price:5 , quantity: 2),
        CartItem(id: 2, name: "vices", price:1 , quantity: 30),
        CartItem(id: 3, name: "clous", price:1 , quantity: 30),
        
      ]);

      final result = await cartService.getTotal();

      expect(result, 70);
    
  });

  test('retourne la qté total des items du panier',() async {
    when(() => mockRepository.getItems()).thenAnswer(
      (_) async => [
          CartItem(id: 1, name: "tournevis", price:5 , quantity: 2),
        CartItem(id: 2, name: "vices", price:1 , quantity: 30),
        CartItem(id: 3, name: "clous", price:1 , quantity: 30)

      ]
    );
    final result = await cartService.getTotalQuantity();

    expect(result,62);
  });

  test('retourne vrai si le panier est vide',() async {
     when(() => mockRepository.getItems()).thenAnswer(
      (_) async => [
          CartItem(id: 1, name: "tournevis", price:5 , quantity: 2),
        CartItem(id: 2, name: "vices", price:1 , quantity: 30),
        CartItem(id: 3, name: "clous", price:1 , quantity: 30)

      ]
    );

    final result = await cartService.isEmpty();

    expect(result, true);

  });

    test('retourne false si le panier est vide',() async {
     when(() => mockRepository.getItems()).thenAnswer(
      (_) async => [
       

      ]
    );

    final result = await cartService.isEmpty();

    expect(result, false);

  });


  test('getTotal lance une exception si le repository échoue', () async {
  // ARRANGE : le mock lance une erreur
  when(() => mockRepository.getItems()).thenThrow(
    Exception('Erreur de connexion'),
  );

  // ACT & ASSERT : on vérifie que l'exception remonte
  expect(
    () => cartService.getTotal(),
    throwsA(isA<Exception>()),
  );
});

test('clearCartIfEmpty n\'appelle PAS clearCart si le panier contient des items', () async {
  // ARRANGE : le panier n'est pas vide
  when(() => mockRepository.getItems()).thenAnswer(
    (_) async => [
      CartItem(id: 1, name: "tournevis", price: 5, quantity: 2),
    ],
  );

  // ACT
  await cartService.clearCartIfEmpty();

  // ASSERT : clearCart ne doit JAMAIS être appelé
  verifyNever(() => mockRepository.clearCart());
});

test('addItem appelle repository.addItem avec n\'importe quel item', () async {
  // ARRANGE : accepter n'importe quel CartItem
  when(() => mockRepository.addItem(any())).thenAnswer((_) async {});

  // ACT
  final item = CartItem(id: 99, name: "test", price: 1, quantity: 1);
  await cartService.addToCart(item);

  // ASSERT : vérifier que addItem a été appelé avec n'importe quel argument
  verify(() => mockRepository.addItem(any())).called(1);
});
}