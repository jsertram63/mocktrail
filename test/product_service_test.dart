import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_tuto/product_repository.dart';
import 'package:mocktail_tuto/product_service.dart';


class MockProductRepository extends Mock implements ProductRepository {}

void main() {
  // 2. Déclarer les variables
  late MockProductRepository mockRepository;
  late ProductService productService;

  // 3. Initialiser avant chaque test
  setUp(() {
    mockRepository = MockProductRepository();
   productService = ProductService(mockRepository);

});
test('getProductPrice retourne le prix du produit', () async {
  // ARRANGE : when(...).thenAnswer(...) ou thenThrow(...)
  when(()=> mockRepository.getProduct(1)).thenAnswer((_) async => Product(id: 1, name: "canne à peche", price: 29.9)
  );


  final result = await productService.getProductPrice(1);


  expect(result,29.9);


});


test('getTotalPrice', ()async{
  when(() => mockRepository.getAllProducts()).thenAnswer((_) async =>
  [ Product(id: 1, name: "canne a peche", price: 29.9),
   Product(id: 2, name: "fil de peche", price: 10.1),
   Product(id: 3,name: "epuisette", price: 5)]

  );

  final result = await productService.getTotalPrice();

  expect(result,45);


});

test('getUserName lance une exception si le repository échoue', () async {
    // ARRANGE : le mock lance une exception
    when(() => mockRepository.getProduct(1)).thenThrow(
      Exception('Erreur serveur'),
    );

    // ACT & ASSERT : on vérifie que l'exception est bien propagée
    expect(
      () => mockRepository.getProduct(1),
      throwsA(isA<Exception>()),
    );
  });

  




}