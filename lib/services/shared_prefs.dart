import 'package:shared_preferences/shared_preferences.dart';
class SharedpreferenceHelper {
  static String userIdKey=  "USERKEY";
    static String userNameKey=  "USERNAMEKEY";
      static String userEmailKey=  "USERMAILKEY";
        static String userImageKey=  "USERIMAGEKEY";

        Future<bool> saveUserId(String getUserId) async{
          SharedPreferences prefs = await  SharedPreferences.getInstance();
          return prefs.setString(userIdKey,getUserId);
        }
        Future<bool> saveUserName(String getUserName) async{
          SharedPreferences prefs = await  SharedPreferences.getInstance();
          return prefs.setString(userIdKey,getUserName);
        }
          Future<bool> saveUserEmail(String userEmailKey) async{
          SharedPreferences prefs = await  SharedPreferences.getInstance();
          return prefs.setString(userIdKey,userEmailKey);
        }
          Future<bool> saveUserImage(String getUserId) async{
          SharedPreferences prefs = await  SharedPreferences.getInstance();
          return prefs.setString(userIdKey,userImageKey);
        }
}