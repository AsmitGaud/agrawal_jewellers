import 'package:flutter/material.dart';

class ProductDetailProvider with ChangeNotifier {
  // --- SLIDER STATE ---
  int _currentImageIndex = 0;
  int get currentImageIndex => _currentImageIndex;

  void setIndicatorIndex(int index) {
    // [UI_LOGIC_MARKER]: Syncing slider index with page change
    _currentImageIndex = index;
    notifyListeners();
  }

  // --- EXISTING STATE VARIABLES ---
  String _selectedWeight = "9.266";
  String get selectedWeight => _selectedWeight;

  bool _isMaterialExpanded = false;
  bool get isMaterialExpanded => _isMaterialExpanded;

  bool _isShortlisted = false;
  bool get isShortlisted => _isShortlisted;

  int _cartCount = 0;
  int get cartCount => _cartCount;

  // --- METHODS / ACTIONS ---

  // [BACKEND_REQUIRED_HERE #1]
  // [Logic: Fetch new pricing or stock availability based on selected weight]
  void updateWeight(String newWeight) {
    debugPrint("BACKEND_POINT_#1: Updating Price/Stock for Weight: $newWeight");
    _selectedWeight = newWeight;
    notifyListeners();
  }

  void toggleMaterialDetails() {
    // [UI_LOGIC_MARKER]: Toggle animation state for expansion tile
    _isMaterialExpanded = !_isMaterialExpanded;
    notifyListeners();
  }

  // [BACKEND_REQUIRED_HERE #2]
  // [Logic: API call to sync favorite status with user profile]
  Future<void> addToShortlist(String designNo) async {
    _isShortlisted = !_isShortlisted;
    debugPrint("BACKEND_POINT_#2: Shortlist status for $designNo changed to: $_isShortlisted");
    notifyListeners();
  }

  // [BACKEND_REQUIRED_HERE #3]
  // [Logic: API call to add item in database and update global cart state]
  Future<void> addToCart(Map<String, dynamic> product) async {
    debugPrint("BACKEND_POINT_#3: API call to add ${product['designNo']} to Cart");
    _cartCount++;
    notifyListeners();
  }

  // [UI_LOGIC_MARKER]: Smooth scroll utility for accessibility
  void scrollToTop(ScrollController controller) {
    if (controller.hasClients) {
      debugPrint("UI_LOGIC: Scrolling page to top.");
      controller.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }
}