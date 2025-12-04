class User {
  final int id;
  final String name;

  User({required this.id, required this.name});
}

abstract class UserRepository {
  Future<User> getUser(int id);
  Future<List<User>> getAllUsers();
}