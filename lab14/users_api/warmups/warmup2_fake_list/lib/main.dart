
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UsersModel(FakeUserRepository())..load(),
      child: const MyApp(),
    ),
  );
}

// Possible states of the screen.
enum UsersStatus {
  loading,
  error,
  empty,
  data,
}

// Repository contract.
abstract class UserRepository {
  Future<List<String>> getUsers();
}

// Fake repository: no internet needed.
class FakeUserRepository implements UserRepository {
  bool fail = false;
  bool empty = false;

  @override
  Future<List<String>> getUsers() async {
    await Future<void>.delayed(
      const Duration(milliseconds: 600),
    );

    if (fail) {
      throw Exception('No connection');
    }

    if (empty) {
      return [];
    }

    return ['Alice', 'Bob', 'Charlie'];
  }
}

// Application state.
class UsersModel extends ChangeNotifier {
  UsersModel(this.repository);

  final FakeUserRepository repository;

  UsersStatus status = UsersStatus.loading;
  List<String> users = [];

  Future<void> load() async {
    status = UsersStatus.loading;
    notifyListeners();

    try {
      users = await repository.getUsers();

      status = users.isEmpty
          ? UsersStatus.empty
          : UsersStatus.data;
    } catch (_) {
      status = UsersStatus.error;
    }

    notifyListeners();
  }

  void simulateError(bool value) {
    repository.fail = value;
    load();
  }

  void simulateEmpty(bool value) {
    repository.empty = value;
    load();
  }
}

// Main application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fake Users App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const UsersScreen(),
    );
  }
}

// Users screen.
class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fake Users'),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Simulate Error'),
            value: model.repository.fail,
            onChanged: (value) {
              context.read<UsersModel>().simulateError(value);
            },
          ),

          SwitchListTile(
            title: const Text('Simulate Empty'),
            value: model.repository.empty,
            onChanged: (value) {
              context.read<UsersModel>().simulateEmpty(value);
            },
          ),

          const Divider(),

          Expanded(
            child: switch (model.status) {
              UsersStatus.loading => const Center(
                  child: CircularProgressIndicator(),
                ),

              UsersStatus.error => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.wifi_off, size: 60),
                      const SizedBox(height: 12),
                      const Text('No connection'),
                      const SizedBox(height: 15),
                      FilledButton(
                        onPressed: model.load,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),

              UsersStatus.empty => const Center(
                  child: Text('No users found'),
                ),

              UsersStatus.data => ListView.builder(
                  itemCount: model.users.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.person),
                      title: Text(model.users[index]),
                    );
                  },
                ),
            },
          ),
        ],
      ),
    );
  }
}
