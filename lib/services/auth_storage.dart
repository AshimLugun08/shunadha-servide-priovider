import 'package:shared_preferences/shared_preferences.dart';

/// Persists the session token. Swap for flutter_secure_storage if the
/// backend issues long-lived tokens.
class AuthStorage {
  static const _tokenKey = 'auth_token';
  static const _partnerIdKey = 'partner_id';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<String?> readToken() async => (await _prefs).getString(_tokenKey);

  Future<void> saveSession({required String token, required String partnerId}) async {
    final p = await _prefs;
    await p.setString(_tokenKey, token);
    await p.setString(_partnerIdKey, partnerId);
  }

  Future<bool> get hasSession async => (await readToken())?.isNotEmpty ?? false;

  Future<void> clear() async {
    final p = await _prefs;
    await p.remove(_tokenKey);
    await p.remove(_partnerIdKey);
  }
}
