
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/api/api_client.dart';
import 'core/env.dart';
import 'core/storage/secure_store.dart';

import 'features/auth/auth_model.dart';
import 'features/auth/login_screen.dart';

import 'features/settings/settings_model.dart';

import 'features/users/fake_user_repository.dart';
import 'features/users/user_repository.dart';
import 'features/users/users_cache.dart';
import 'features/users/users_model.dart';
import 'features/users/users_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load saved settings before the first screen.
  final prefs = SharedPreferencesAsync();

  final dark =
      await prefs.getBool('darkMode') ?? false;

  final city =
      await prefs.getString('cityFilter');

  // Developer override is disabled in release builds.
  final developerHost = kDebugMode
      ? await prefs.getString('developerApiHost')
      : null;

  final settings = SettingsModel(
    prefs,
    dark: dark,
    city: city,
    developerApiHost: developerHost,
  );

  // Restore secure login token.
  final store = SecureStore();
  final token = await store.readToken();

  // Real API: host comes from Env.
  // In debug mode, Settings may override it.
  final api = ApiClient.withDefaultClient(
    store,
    host: Env.host,
    hostReader: () {
      if (kDebugMode) {
        return settings.developerApiHost ?? Env.host;
      }

      return Env.host;
    },
  );

  // Practice 14: choose real or fake repository.
  final UserRepository repo = Env.useFakes
      ? FakeUserRepository()
      : HttpUserRepository(
          api,
          UsersCache(),
        );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsModel>.value(
          value: settings,
        ),

        ChangeNotifierProvider<AuthModel>(
          create: (_) => AuthModel(
            store,
            token,
          ),
        ),

        ChangeNotifierProvider<UsersModel>(
          create: (_) => UsersModel(repo)..load(),
        ),
      ],
      child: const App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();
    final auth = context.watch<AuthModel>();

    return MaterialApp(
      title: 'Practice 14 - Ship It',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),

      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      themeMode: settings.dark
          ? ThemeMode.dark
          : ThemeMode.light,

      home: auth.signedIn
          ? const UsersScreen()
          : const LoginScreen(),
    );
  }
}
