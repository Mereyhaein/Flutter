import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/core/storage/secure_store.dart';
import 'package:users_api/features/users/user_repository.dart';
import 'package:users_api/features/users/users_cache.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HttpUserRepository repo;

  HttpUserRepository makeRepo(MockClient client) {
    return HttpUserRepository(
      ApiClient(client, SecureStore(), tokenReader: () async => null),
      UsersCache(),
    );
  }

  tearDown(() {
    repo.dispose();
  });

  test('404 maps to NotFoundException', () async {
    final client = MockClient((request) async {
      return http.Response('{"error":"gone"}', 404);
    });

    repo = makeRepo(client);

    await expectLater(repo.getById(99), throwsA(isA<NotFoundException>()));
  });

  test('500 maps to ServerException', () async {
    final client = MockClient((request) async {
      return http.Response('{}', 500);
    });

    repo = makeRepo(client);

    await expectLater(repo.getById(1), throwsA(isA<ServerException>()));
  });

  test('SocketException maps to NoConnection', () async {
    final client = MockClient((request) async {
      throw const SocketException('down');
    });

    repo = makeRepo(client);

    await expectLater(repo.getById(1), throwsA(isA<NoConnectionException>()));
  });

  test('Numeric latitude maps to BadResponse', () async {
    const bad =
        '{"id":1,"name":"A",'
        '"username":"a","email":"a@a.com",'
        '"phone":"123","website":null,'
        '"address":{"street":"S","suite":"1",'
        '"city":"C","zipcode":"0",'
        '"geo":{"lat":-37.3159,"lng":"81.1496"}},'
        '"company":{"name":"X","catchPhrase":"Y"}}';

    final client = MockClient((request) async {
      return http.Response(bad, 200);
    });

    repo = makeRepo(client);

    await expectLater(repo.getById(1), throwsA(isA<BadResponseException>()));
  });
}
