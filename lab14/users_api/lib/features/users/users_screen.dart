import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_exception.dart';
import '../profile/profile_screen.dart';
import '../settings/settings_model.dart';
import '../settings/settings_screen.dart';
import 'new_user_screen.dart';
import 'user.dart';
import 'user_detail_screen.dart';
import 'users_model.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final city = context.watch<SettingsModel>().city;

    final visible = city == null
        ? model.items
        : model.items.where((user) => user.address.city == city).toList();

    return Scaffold(
      appBar: _UsersAppBar(city: city),
      body: _UsersContent(model: model, users: visible),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const NewUserScreen()),
          );
        },
        icon: const Icon(Icons.person_add),
        label: const Text('New user'),
      ),
    );
  }
}

class _UsersAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _UsersAppBar({required this.city});

  final String? city;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(city == null ? 'Users' : 'Users · $city'),
      actions: [
        IconButton(
          tooltip: 'Profile',
          icon: const Icon(Icons.account_circle_outlined),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
            );
          },
        ),
        IconButton(
          tooltip: 'Settings',
          icon: const Icon(Icons.settings_outlined),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            );
          },
        ),
      ],
    );
  }
}

class _UsersContent extends StatelessWidget {
  const _UsersContent({required this.model, required this.users});

  final UsersModel model;
  final List<User> users;

  @override
  Widget build(BuildContext context) {
    if (model.loading && model.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    final error = model.error;

    if (error != null) {
      return _UsersErrorView(error: error, onRetry: model.load);
    }

    return Column(
      children: [
        if (model.fromCache)
          MaterialBanner(
            content: const Text('Saved data · no connection · Retry'),
            actions: [
              TextButton(
                onPressed: () => unawaited(model.load()),
                child: const Text('Retry'),
              ),
            ],
          ),
        if (model.loading) const LinearProgressIndicator(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: model.load,
            child: users.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 150),
                      Center(child: Text('No users in this city')),
                    ],
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: users.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final user = users[index];

                      return _UserTile(user: user);
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class _UserTile extends StatelessWidget {
  const _UserTile({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text(user.name.isEmpty ? '?' : user.name[0]),
      ),
      title: Text(user.name),
      subtitle: Text('${user.email}\n${user.address.city}'),
      isThreeLine: true,
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => UserDetailScreen(user: user)),
        );
      },
    );
  }
}

class _UsersErrorView extends StatelessWidget {
  const _UsersErrorView({required this.error, required this.onRetry});

  final ApiException error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    String message = 'Unexpected response';

    if (error is NoConnectionException) {
      message = 'No connection';
    } else if (error is NotFoundException) {
      message = 'Users not found (404)';
    } else if (error is UnauthorizedException) {
      message = 'Unauthorized (401)';
    } else if (error is ServerException) {
      message = 'Server error';
    } else if (error is BadResponseException) {
      message = 'Unexpected response';
    }

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.warning_amber_outlined, size: 50),
          const SizedBox(height: 12),
          Text(message),
          const SizedBox(height: 16),
          FilledButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
