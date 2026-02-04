import 'package:flutter/material.dart';
import 'package:agrawal_jewellers/data/models/dummy _database.dart';

class CartProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _items = [];
  Map<String, String> _summary = {};
  String _selectedFilter = 'Category';

  List<Map<String, dynamic>> get items => _items;
  Map<String, String> get summary => _summary;
  String get selectedFilter => _selectedFilter;

  // [BACKEND_REQUIRED_HERE #1]
  // [Logic: Fetching initial cart items from local DB or API]
  void loadCartData() {
    debugPrint("BACKEND_POINT_#1: Loading items from Dummy_Database");
    _items = List<Map<String, dynamic>>.from(Dummy_Database.cartItems);
    _recalculateSummary();
    notifyListeners();
  }

  // --- QUANTITY UPDATE LOGIC ---
  void updateQuantity(int index, int newQty) {
    if (index >= 0 && index < _items.length) {
      // [UI_LOGIC_MARKER]: Update item quantity and trigger recalculation
      _items[index]['pcs'] = newQty;
      _recalculateSummary();
      notifyListeners();
      debugPrint("UI_LOGIC: Quantity updated for index $index to $newQty");
    }
  }

  void updateFilter(String newValue) {
    // [UI_LOGIC_MARKER]: Sorting logic based on selected filter
    _selectedFilter = newValue;
    _items.sort((a, b) => a[newValue.toLowerCase()].toString()
        .compareTo(b[newValue.toLowerCase()].toString()));
    notifyListeners();
  }

  // [BACKEND_REQUIRED_HERE #2]
  // [Logic: Sync item removal with backend/local storage]
  void removeItem(int index) {
    if (index >= 0 && index < _items.length) {
      debugPrint("BACKEND_POINT_#2: Removing item: ${_items[index]['name']}");
      _items.removeAt(index);
      _recalculateSummary();
      notifyListeners();
    }
  }

  // --- REAL MATH LOGIC ---
  void _recalculateSummary() {
    // [UI_LOGIC_MARKER]: Mathematical calculation for Total Weight & Pcs
    double totalNetWt = 0.0;
    int totalPcs = 0;

    for (var item in _items) {
      double wt = double.tryParse(item['netWt'].toString()) ?? 0.0;
      int qty = int.tryParse(item['pcs'].toString()) ?? 1;

      totalNetWt += (wt * qty);
      totalPcs += qty;
    }

    _summary = {
      'totalNet': totalNetWt.toStringAsFixed(3), // Accurate to 3 decimals
      'totalPcs': totalPcs.toString(),
    };
  }

  // [BACKEND_REQUIRED_HERE #3]
  // [Logic: Final Checkout/Order Placement API call]
  void placeOrder() {
    debugPrint("BACKEND_POINT_#3: Placing Order - Total Weight: ${_summary['totalNet']} gms");
    // Yahan API call aayegi jo cart clear karegi aur order history update karegi
  }
}