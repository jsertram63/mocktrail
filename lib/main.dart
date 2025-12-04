import 'package:flutter/material.dart';
import 'package:mocktail_tuto/counter_page.dart';
import 'package:mocktail_tuto/user_page.dart';
import 'package:mocktail_tuto/user_repository.dart';
import 'package:mocktail_tuto/user_service.dart';

void main() {
  // Créer une vraie implémentation du repository
  final userRepository = RealUserRepository();
  final userService = UserService(userRepository);

  runApp(MyApp(userService: userService));
}class MyApp extends StatelessWidget {
  final UserService userService;

  const MyApp({super.key, required this.userService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mocktail Tuto -',
      home: UserPage(userService: userService),
    );
  }
}



class RealUserRepository implements UserRepository {
  @override
  Future<User> getUser(int id) async {
    // Simule un appel API
    await Future.delayed(const Duration(seconds: 1));
    return User(id: id, name: 'Utilisateur $id');
  }

  @override
  Future<List<User>> getAllUsers() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      User(id: 1, name: 'Alice'),
      User(id: 2, name: 'Bob'),
    ];
  }
}