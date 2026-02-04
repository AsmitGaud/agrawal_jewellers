import 'package:flutter/material.dart';
import '../../data/models/dummy _database.dart';

class HomeProvider extends ChangeNotifier {
  List<String> _bannersData = [];
  List<Map<String, dynamic>> _goldRatesData = [];
  List<Map<String, dynamic>> _collectionsData = [];
  bool _isLoading = true;

  bool get isLoading => _isLoading;
  List<String> get banners => _bannersData;
  List<Map<String, dynamic>> get goldRates => _goldRatesData;
  List<Map<String, dynamic>> get collections => _collectionsData;

  // [UI_LOGIC_MARKER]: Changed from 'void' to 'Future<void>' to fix 'await' error in UI
  // [BACKEND_REQUIRED_HERE #1]: Global Home Data Fetching (Banners, Rates, Collections)
  Future<void> loadHomeData() async {
    // [UI_LOGIC_MARKER]: Setting loading state to true before starting fetch
    _isLoading = true;
    notifyListeners();

    debugPrint("BACKEND_POINT_#1: loadHomeData called - Fetching from Dummy_Database");

    try {
      // [UI_LOGIC_MARKER]: Simulating a small delay for realistic network feel
      await Future.delayed(const Duration(milliseconds: 500));

      // [BACKEND_REQUIRED_HERE #2]: Map dynamic gold rates from API
      // Accessing static members of Dummy_Database
      _bannersData = List<String>.from(Dummy_Database.bannerImages);
      _goldRatesData = List<Map<String, dynamic>>.from(Dummy_Database.goldRates);
      _collectionsData = List<Map<String, dynamic>>.from(Dummy_Database.collections);

      // [UI_LOGIC_MARKER]: Resetting loading state after success
      _isLoading = false;

      // [UI_LOGIC_MARKER]: Notifying UI to rebuild with new data
      notifyListeners();

      debugPrint("BACKEND_POINT_#1: Data loaded successfully. Count: ${_collectionsData.length} collections.");
    } catch (e) {
      _isLoading = false;
      // [BACKEND_REQUIRED_HERE #3]: Error tracking and reporting logic
      debugPrint("BACKEND_POINT_#1: ERROR fetching data: $e");
      notifyListeners();
    }
  }
}