import 'package:hive/hive.dart';

class UserStorage {
  static const String usersBoxName = 'users';

  static Box get _box => Hive.box(usersBoxName);

  static Future<void> init() async {
    if (!Hive.isBoxOpen(usersBoxName)) {
      await Hive.openBox(usersBoxName);
    }
  }

  static Future<bool> register(String username, String password) async {
    if (username.isEmpty || password.isEmpty) return false;
    if (_box.containsKey(username)) return false; // user exists
    await _box.put(username, password); // store raw password (could hash)
    return true;
  }

  static bool validate(String username, String password) {
    if (!_box.containsKey(username)) return false;
    final stored = _box.get(username);
    return stored == password;
  }
}
