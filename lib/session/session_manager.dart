
import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static final SessionManager _sessionManager = SessionManager.internal();
  factory SessionManager() => _sessionManager;

  SessionManager.internal();

  late SharedPreferences sharedPreferences;

  Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static String user = "user";



  set saveUserVal(String val) => sharedPreferences.setString(user, val);
  String get saveUserVal => sharedPreferences.getString(user) ?? "";


}
