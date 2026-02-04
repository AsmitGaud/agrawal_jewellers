import 'package:flutter/material.dart';
import 'package:agrawal_jewellers/data/models/dummy _database.dart';

class CartProvider extends ChangeNotifier {
  // Private variables
  List<Map<String, dynamic>> _items = [];
  Map<String, String> _summary = {};

  // Getters for UI
  List<Map<String, dynamic>> get items => _items;
  Map<String, String> get summary => _summary;

  // [BACKEND_REQUIRED_HERE #1]
  // [Logic: Load cart items from API or Local SQLite Database]
  void loadCartData() {
    debugPrint("BACKEND_POINT_#1: Fetching cart data from Dummy_Database");
    _items = List<Map<String, dynamic>>.from(Dummy_Database.cartItems);
    _summary = Map<String, String>.from(Dummy_Database.cartSummary);

    // [UI_LOGIC_MARKER]: Notifying UI to build the list
    notifyListeners();
  }

  // Frontend action: Item delete karna
  void removeItem(int index) {
    if (index >= 0 && index < _items.length) {
      // [UI_LOGIC_MARKER]: Local list manipulation
      _items.removeAt(index);

      // [BACKEND_REQUIRED_HERE #2]
      // [Logic: Recalculate totals (Net Weight/Pcs) after item removal]
      debugPrint("BACKEND_POINT_#2: Item removed at $index. Recalculating summary...");

      notifyListeners();
    }
  }

  // Place Order Action
  void processOrder() {
    // [BACKEND_REQUIRED_HERE #3]
    // [Logic: Post Cart data to Server and handle Order Response]
    debugPrint("BACKEND_POINT_#3: API call to place order with ${items.length} items.");
  }
}