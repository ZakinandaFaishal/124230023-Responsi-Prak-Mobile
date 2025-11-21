import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class CartStorage {
  static const String cartKey = 'cart_items';
  // Notifier untuk mem-broadcast perubahan jumlah item cart.
  static final StreamController<int> _countController =
      StreamController<int>.broadcast();

  static Stream<int> get cartCountStream => _countController.stream;

  static Future<List<int>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(cartKey) ?? [];
    return list.map((e) => int.tryParse(e) ?? 0).where((e) => e != 0).toList();
  }

  static Future<bool> isInCart(int productId) async {
    final items = await getCartItems();
    return items.contains(productId);
  }

  static Future<void> toggleCart(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getCartItems();
    if (items.contains(productId)) {
      items.remove(productId);
    } else {
      items.add(productId);
    }
    final strItems = items.map((e) => e.toString()).toList();
    await prefs.setStringList(cartKey, strItems);
    _countController.add(items.length);
  }
}
