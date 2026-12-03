import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';

typedef UsersResult = ({List<User> items, bool fromCache});

abstract interface class UserRepository {
  Future<UsersResult> getAll();
  Future<User> getById(int id);
  Future<User> create(User draft);
  void dispose();
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api, this._cache);

  final ApiClient _api;
  final UsersCache _cache;

  @override
  Future<UsersResult> getAll() async {
    try {
      final data = await _api.get('/users');
      final raw = data as List<dynamic>;

      final users = raw.map((item) {
        return User.fromJson(item as Map<String, dynamic>);
      }).toList();

      try {
        await _cache.save(users);
      } catch (_) {
        // Fresh data can still be shown if caching fails.
      }

      return (items: users, fromCache: false);
    } on NoConnectionException {
      List<User>? cached;

      try {
        cached = await _cache.load();
      } catch (error) {
        throw BadResponseException('Cannot read saved users: $error');
      }

      if (cached == null) rethrow;

      return (items: cached, fromCache: true);
    } on ApiException {
      rethrow;
    } on TypeError {
      throw const BadResponseException('users: invalid JSON field type');
    } catch (error) {
      throw BadResponseException('users: $error');
    }
  }

  @override
  Future<User> getById(int id) async {
    try {
      final data = await _api.get('/users/$id');

      return User.fromJson(data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } on TypeError {
      throw const BadResponseException('users: invalid JSON field type');
    } catch (error) {
      throw BadResponseException('users/$id: $error');
    }
  }

  @override
  Future<User> create(User draft) async {
    try {
      final data = await _api.post('/users', draft.toJson());

      return User.fromJson(data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (error) {
      throw BadResponseException('create: $error');
    }
  }

  @override
  void dispose() {
    _api.close();
  }
}
