import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'package:users_api/features/settings/settings_model.dart';
import 'package:users_api/features/users/fake_user_repository.dart';
import 'package:users_api/features/users/users_model.dart';
import 'package:users_api/features/users/users_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  tearDown(() {
    SharedPreferencesAsyncPlatform.instance = null;
  });

  testWidgets('Shows No connection and Retry', (tester) async {
    final repository = FakeUserRepository(fail: true);
    final model = UsersModel(repository);

    await model.load();

    final settings = SettingsModel(
      SharedPreferencesAsync(),
      dark: false,
      city: null,
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<UsersModel>.value(value: model),
          ChangeNotifierProvider<SettingsModel>.value(value: settings),
        ],
        child: const MaterialApp(home: UsersScreen()),
      ),
    );

    expect(find.text('No connection'), findsOneWidget);

    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();

    expect(find.text('No connection'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());

    model.dispose();
    settings.dispose();
  });
}
