import 'package:shared_preferences/shared_preferences.dart';

/// Singleton that manages user session persistence via [SharedPreferences].
class SessionManager {
  static final SessionManager _sessionManager = SessionManager._internal();
  factory SessionManager() => _sessionManager;

  SessionManager._internal();

  late SharedPreferences sharedPreferences;

  Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static const String _userKey = 'user';

  set saveUserVal(String val) => sharedPreferences.setString(_userKey, val);
  String get saveUserVal => sharedPreferences.getString(_userKey) ?? '';
}
