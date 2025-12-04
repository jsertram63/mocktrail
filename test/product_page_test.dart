import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_tuto/product_page.dart';
import 'package:mocktail_tuto/product_repository.dart';
import 'package:mocktail_tuto/product_service.dart';

class MockProductRepository extends Mock implements ProductRepository {}

void main() {
  late MockProductRepository mockRepository;
  late ProductService productService;

  setUp(() {
    mockRepository = MockProductRepository();
    productService = ProductService(mockRepository);
  });

  testWidgets('affiche le titre Boutique Pêche', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: ProductPage(productService: productService),
    ),
  );

  expect(find.text('Boutique Pêche'), findsOneWidget);
});

 testWidgets('affiche le total quand on clique sur le bouton', (tester) async {
  // ARRANGE : stubber getAllProducts pour retourner une liste
  when(() => mockRepository.getAllProducts()).thenAnswer(
    (_) async =>   [ Product(id: 1, name: "canne a peche", price: 29.9),
   Product(id: 2, name: "fil de peche", price: 10.1),
   Product(id: 3,name: "epuisette", price: 5)]
  );

  await tester.pumpWidget(
    MaterialApp(
      home: ProductPage(productService: productService),
    ),
  );

  // ACT : cliquer sur le bouton
  await tester.tap(find.text("Voir le total"));
  await tester.pumpAndSettle();

  // ASSERT : vérifier que le total s'affiche
  expect(find.text("Total: 45.0 €"), findsOneWidget);
});

testWidgets('affiche une erreur si le chargement échoue', (tester) async {
  // ARRANGE : le repository lance une exception
  when(() => mockRepository.getAllProducts()).thenThrow(
    Exception('Erreur serveur'),
  );

  await tester.pumpWidget(
    MaterialApp(
      home: ProductPage(productService: productService),
    ),
  );

  // ACT : cliquer sur le bouton
  await tester.tap(find.text('Voir le total'));
  await tester.pumpAndSettle();

  // ASSERT : le message d'erreur s'affiche
  expect(find.text('Impossible de charger les produits'), findsOneWidget);
});
}