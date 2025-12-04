import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_tuto/order_repository.dart';
import 'package:mocktail_tuto/order_service.dart';

class MockOrderRepository extends Mock implements OrderRepository {}

void main() {
  // 2. Déclarer les variables
  late MockOrderRepository mockRepository;
  late OrderService orderService;

  // 3. Initialiser avant chaque test
  setUp(() {
    mockRepository = MockOrderRepository();
    orderService = OrderService(mockRepository);
  });


  test('get le prix du premier order', () async {
  
  when(() => mockRepository.getOrder(1)).thenAnswer(
    (_) async => Order(id: 1, customerName: "premier paiement", amount: 10.60, isPaid: true));

  final result = await orderService.getOrderAmount(1);

  expect(result, 10.60);
  });

  test('getOrderAmount appelle getOrder une seule fois', () async {
  // ARRANGE
  when(() => mockRepository.getOrder(1)).thenAnswer(
    (_) async =>  Order(id: 1, customerName: "premier paiement", amount: 10.60, isPaid: true));

  // ACT
   await orderService.getOrderAmount(1);

  // ASSERT : vérifier que getOrder(1) a été appelé 1 fois
   verify(() => mockRepository.getOrder(1)).called(1);
  });


  test('getPaidTotalByCustomer', () async {
    when(()  => mockRepository.getOrdersByCustomer("Julien")).thenAnswer(
      (_) async =>
    [
      Order(id: 1, customerName: "Julien", amount: 10, isPaid: true),
      Order(id: 2, customerName: "Julien", amount: 5, isPaid: false),
      Order(id: 3, customerName: "Julien", amount: 100, isPaid: true)
    ]);
    final result = await orderService.getPaidTotalByCustomer("Julien");

    expect(result, 110);
  });

  test('remove order by id',() async {
    when(() => mockRepository.deleteOrder(1)).thenAnswer(
      (_) async {});
    
    final result = await orderService.removeOrder(1);

    expect(result, true);

  


  });
  
}