import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const LOGGED_IN_USER = "LOGGED_IN_USER";
  static const OTP_METHOD = "OTP_METHOD";

  static Future<void>login(String identity)async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(LOGGED_IN_USER, identity);
  }

  static Future<void>logout() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(LOGGED_IN_USER);
    await prefs.remove(OTP_METHOD);
  }

  static Future<bool>isLoggedIn()async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(LOGGED_IN_USER);
  }

  static Future<String?>getLoggedInUser()async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(LOGGED_IN_USER);
  }

  //OTP METHOD
static Future<void>saveOtpMethod(String method)async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(OTP_METHOD, method);
}

static Future<String?>getOtpMethod()async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(OTP_METHOD);
 }
}