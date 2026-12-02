import '../../core/api/api_exception.dart';
import 'user.dart';
import 'user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  final bool fail;
  final Duration delay;

  List<User> get fakeUsers => [
    _makeUser(1, 'Alice', 'Almaty'),
    _makeUser(2, 'Bob', 'Astana'),
  ];

  User _makeUser(int id, String name, String city) {
    return User(
      id: id,
      name: name,
      username: 'user$id',
      email: 'user$id@example.com',
      phone: '+123456789',
      website: null,
      address: Address(
        street: 'Main Street',
        suite: 'Apt 1',
        city: city,
        zipcode: '050000',
        geo: const Geo(lat: 43.2, lng: 76.9),
      ),
      company: (name: 'Demo Company', catchPhrase: 'Hello world'),
    );
  }

  @override
  Future<UsersResult> getAll() async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    if (fail) {
      throw const NoConnectionException();
    }

    return (items: fakeUsers, fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    if (fail) {
      throw const NoConnectionException();
    }

    for (final user in fakeUsers) {
      if (user.id == id) return user;
    }

    throw const NotFoundException();
  }

  @override
  Future<User> create(User draft) async {
    if (fail) {
      throw const NoConnectionException();
    }

    return draft;
  }

  @override
  void dispose() {}
}
