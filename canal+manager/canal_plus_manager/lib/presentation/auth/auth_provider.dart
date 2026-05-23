import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../../data/database/app_database.dart';

final secureStorageProvider = Provider((ref) => const FlutterSecureStorage());

// Need a provider for the database
final databaseProvider = Provider((ref) => AppDatabase());

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<bool>>((ref) {
  return AuthNotifier(
    ref.watch(databaseProvider),
    ref.watch(secureStorageProvider),
  );
});

class AuthNotifier extends StateNotifier<AsyncValue<bool>> {
  final AppDatabase _db;
  final FlutterSecureStorage _storage;
  int _failedAttempts = 0;

  AuthNotifier(this._db, this._storage) : super(const AsyncValue.loading()) {
    _checkInitialState();
  }

  Future<void> _checkInitialState() async {
    final token = await _storage.read(key: 'auth_token');
    if (token != null) {
      state = const AsyncValue.data(true);
    } else {
      state = const AsyncValue.data(false);
    }
  }

  Future<bool> login(String username, String password) async {
    state = const AsyncValue.loading();
    try {
      if (_failedAttempts >= 5) {
        state = AsyncValue.error('Trop de tentatives. Veuillez patienter.', StackTrace.current);
        return false;
      }

      final bytes = utf8.encode(password);
      final hash = sha256.convert(bytes).toString();

      final user = await (_db.select(_db.utilisateurs)
            ..where((u) => u.login.equals(username))
            ..where((u) => u.motDePasseHash.equals(hash))
            ..where((u) => u.actif.equals(true)))
          .getSingleOrNull();

      if (user != null) {
        _failedAttempts = 0;
        await _storage.write(key: 'auth_token', value: 'token_${user.id}');
        state = const AsyncValue.data(true);
        return true;
      } else {
        _failedAttempts++;
        state = const AsyncValue.data(false);
        return false;
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
    state = const AsyncValue.data(false);
  }
}
