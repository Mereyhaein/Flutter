import 'package:flutter_test/flutter_test.dart';
import 'package:warmup3_form/validation.dart';

void main() {
  group('Name validation', () {
    test('Empty name', () {
      expect(validateName(''), 'Name is required');
    });

    test('Short name', () {
      expect(validateName('A'), 'Name must have at least 2 characters');
    });

    test('Valid name', () {
      expect(validateName('Alice'), isNull);
    });
  });

  group('Email validation', () {
    test('Empty email', () {
      expect(validateEmail(''), 'Email is required');
    });

    test('Invalid email', () {
      expect(validateEmail('alice'), 'Enter a valid email');
    });

    test('Valid email', () {
      expect(validateEmail('alice@example.com'), isNull);
    });
  });
}
