
import 'package:c1220566/%20%20modules/user_model.dart';
import 'package:c1220566/%20%20modules/user_service.dart';
import 'package:flutter/material.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  final _service = UserService();
  late Future<List<User>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.fetchUsers(); // <= returns 10 users
  }

  Future<void> _refresh() async {
    setState(() => _future = _service.fetchUsers());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users (10)')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<User>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snap.hasError) {
              return ListView(
                children: [
                  const SizedBox(height: 120),
                  Center(child: Text('Error: ${snap.error}')),
                  const SizedBox(height: 12),
                  Center(
                    child: FilledButton(
                      onPressed: _refresh,
                      child: const Text('Try again'),
                    ),
                  ),
                ],
              );
            }

            final users = snap.data ?? [];
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: users.length, // <= should be 10
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final u = users[i];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(u.id.toString())),
                    title: Text(u.name),
                    subtitle: Text('@${u.username}\n${u.email}'),
                    isThreeLine: true,
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Clicked: ${u.name}')),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
