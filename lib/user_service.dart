import 'user_repository.dart';

class UserService {
  final UserRepository repository;

  UserService(this.repository);

  Future<String> getUserName(int id) async {
    final user = await repository.getUser(id);
    return user.name;
  }

  Future<int> countUsers() async {
    final users = await repository.getAllUsers();
    return users.length;
  }
}