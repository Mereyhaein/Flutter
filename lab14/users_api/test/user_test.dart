import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/features/users/user.dart';

const raw =
    '{"id":1,"name":"Leanne Graham",'
    '"username":"Bret",'
    '"email":"leanne@example.com",'
    '"phone":"123456789","website":null,'
    '"address":{"street":"Kulas Light",'
    '"suite":"Apt. 556",'
    '"city":"Gwenborough",'
    '"zipcode":"92998-3874",'
    '"geo":{"lat":"-37.3159","lng":"81.1496"}},'
    '"company":{"name":"Romaguera-Crona",'
    '"catchPhrase":"Hi"}}';

void main() {
  test('Valid JSON parses user', () {
    final json = jsonDecode(raw) as Map<String, dynamic>;

    final user = User.fromJson(json);

    expect(user.name, 'Leanne Graham');
    expect(user.address.city, 'Gwenborough');
    expect(user.address.geo.lat, -37.3159);
    expect(user.address.geo.lat, isA<double>());
  });

  test('String ID throws TypeError', () {
    final json = jsonDecode(raw) as Map<String, dynamic>;

    json['id'] = '1';

    expect(() => User.fromJson(json), throwsA(isA<TypeError>()));
  });

  test('Numeric latitude throws TypeError', () {
    expect(
      () => Geo.fromJson({'lat': -37.3159, 'lng': '81.1496'}),
      throwsA(isA<TypeError>()),
    );
  });
}
