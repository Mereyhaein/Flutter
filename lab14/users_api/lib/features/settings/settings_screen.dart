
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/env.dart';
import '../about/about_screen.dart';
import '../auth/auth_model.dart';
import '../users/users_model.dart';
import 'settings_model.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Dark mode'),
            subtitle: const Text('Saved after restart'),
            secondary: const Icon(Icons.dark_mode_outlined),
            value: settings.dark,
            onChanged: (value) {
              unawaited(settings.setDark(value));
            },
          ),

          const Divider(),
          const SizedBox(height: 16),

          const _CityFilter(),

          const Divider(height: 36),

          if (kDebugMode) ...[
            const _DeveloperHostTile(),
            const Divider(),
          ],

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            subtitle: const Text(
              'Version, environment and licenses',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AboutScreen(),
                ),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign out'),
            onTap: () async {
              try {
                await context.read<AuthModel>().logout();

                if (!context.mounted) return;

                Navigator.of(context).popUntil(
                  (route) => route.isFirst,
                );
              } catch (error) {
                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Sign out failed: $error'),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

class _CityFilter extends StatelessWidget {
  const _CityFilter();

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();
    final users = context.watch<UsersModel>();

    final cities = users.items
        .map((user) => user.address.city)
        .where((city) => city.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final selected = settings.city;

    if (selected != null && !cities.contains(selected)) {
      cities.add(selected);
      cities.sort();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'City filter',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        DropdownButtonFormField<String>(
          key: ValueKey<String?>(selected),
          initialValue: selected,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Show users from city',
            border: OutlineInputBorder(),
          ),
          items: [
            const DropdownMenuItem<String>(
              value: null,
              child: Text('All cities'),
            ),
            ...cities.map(
              (city) => DropdownMenuItem<String>(
                value: city,
                child: Text(city),
              ),
            ),
          ],
          onChanged: (value) {
            unawaited(settings.setCity(value));
          },
        ),
      ],
    );
  }
}

class _DeveloperHostTile extends StatelessWidget {
  const _DeveloperHostTile();

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();

    return ListTile(
      leading: const Icon(Icons.developer_mode),
      title: const Text('Developer: API host'),
      subtitle: Text(
        settings.developerApiHost ?? Env.host,
      ),
      trailing: const Icon(Icons.edit_outlined),
      onTap: () async {
        await _editHost(context);
      },
    );
  }

  Future<void> _editHost(BuildContext context) async {
    final settings = context.read<SettingsModel>();
    final users = context.read<UsersModel>();

    var typedHost = settings.developerApiHost ?? Env.host;

    final newHost = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Developer API Host'),
          content: TextFormField(
            initialValue: typedHost,
            decoration: const InputDecoration(
              labelText: 'Host',
              hintText: 'example.invalid',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              typedHost = value.trim();
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, '');
              },
              child: const Text('Default'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, typedHost);
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );

    if (!context.mounted || newHost == null) return;

    final host = newHost.trim();

    if (host.isNotEmpty) {
      final uri = Uri.tryParse('https://$host');

      if (uri == null ||
          uri.host.isEmpty ||
          host.contains('/') ||
          host.contains('@') ||
          host.contains(' ')) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Enter a host without https:// or paths',
            ),
          ),
        );
        return;
      }
    }

    await settings.setDeveloperApiHost(
      host.isEmpty || host == Env.host ? null : host,
    );

    // Load users again using the selected API host.
    await users.load();
  }
}
