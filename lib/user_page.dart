import 'package:flutter/material.dart';
import 'user_repository.dart';
import 'user_service.dart';

class UserPage extends StatefulWidget {
  final UserService userService;

  const UserPage({super.key, required this.userService});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  String? _userName;
  bool _isLoading = false;
  String? _error;

  Future<void> _loadUser() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final name = await widget.userService.getUserName(1);
      setState(() {
        _userName = name;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Erreur de chargement';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading) const CircularProgressIndicator(),
            if (_userName != null) Text('Bonjour $_userName'),
            if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadUser,
              child: const Text('Charger utilisateur'),
            ),
          ],
        ),
      ),
    );
  }
}