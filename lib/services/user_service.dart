import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class UserService {
  static const String _keyEmail = "current_user_email";
  static const String _keyName = "current_user_name";

  // Save
  Future<void> saveCurrentUser(User user) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_keyEmail, user.email);
    await sp.setString(_keyName, user.fullName);
    print("User saved successfully");
  }

  // Load
  Future<User?> getCurrentUser() async {
    final sp = await SharedPreferences.getInstance();

    final email = sp.getString(_keyEmail);
    final name = sp.getString(_keyName);

    // If nothing saved yet, email will be null
    if (email == null || name == null) {
      return null;
    }

    print("User loaded successfully");
    return User(fullName: name, email: email);
  }

  // Clear
  Future<void> clearCurrentUser() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_keyEmail);
    await sp.remove(_keyName);
    print("User cleared");
  }
}
