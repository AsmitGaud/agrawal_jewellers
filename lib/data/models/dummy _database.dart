import 'package:flutter/material.dart';

class Dummy_Database {
  // [BACKEND_REQUIRED_HERE #1]
  // [Logic: Real-time Live Gold Rate API integration (e.g., GoldPrice.org or Metals-API)]
  // 1. HOME SCREEN: Gold Rates Data
  static const List<Map<String, dynamic>> goldRates = [
    {
      "title": "GOLD (\$)",
      "value": "5240.99",
      "low": "5157.3",
      "high": "5247.36",
      "bgColor": Color(0xFF323B8B),
      "textColor": Colors.white,
    },
    {
      "title": "USD / INR",
      "value": "91.569",
      "low": "91.528",
      "high": "91.662",
      "bgColor": Color(0xFFFF0000), // Red
      "textColor": Colors.white,
    },
    {
      "title": "GOLD COST",
      "value": "160809",
      "low": "159900",
      "high": "162429",
      "bgColor": Color(0xFFE5E5E5),
      "textColor": Colors.black,
    },
    {
      "title": "GOLD JEWELLERY WITH 3% GST",
      "value": "167794",
      "low": null,
      "high": null,
      "bgColor": Color(0xFFE5E5E5),
      "textColor": Colors.black,
    },
    {
      "title": "GOLD 9999 WITH 3% GST",
      "value": "166688",
      "low": null,
      "high": null,
      "bgColor": Color(0xFFE5E5E5),
      "textColor": Colors.black,
    },
  ];

  // [BACKEND_REQUIRED_HERE #2]
  // [Logic: Dynamic image URLs fetch from Firebase or AWS S3 bucket]
  // 2. HOME SCREEN: Banner Images
  static const List<String> bannerImages = [
    "assets/local/images/Collection2.jpeg",
    "assets/local/images/Collection1.jpeg",
    "assets/local/images/jewellery.jpeg"
  ];

  // [BACKEND_REQUIRED_HERE #3]
  // [Logic: Category mapping and dynamic design counts from SQL Database]
  // 3. HOME SCREEN: Our Collections Data
  static const List<Map<String, dynamic>> collections = [
    {
      "id"   : "Collection 1",
      "title": "ANTIQUE COLLECTION",
      "designs": "131 Designs",
      "image": "assets/local/images/Collection1.jpeg",
    },
    {
      "id" :"Collection 2",
      "title": "RAAS PREMIUM MEENA",
      "designs": "1602 Designs",
      "image": "assets/local/images/Collection2.jpeg",
    }
  ];

  // [BACKEND_REQUIRED_HERE #4]
  // [Logic: API for fetching single product full details using Stock ID/Design No]
  // 4. UPDATED: LALTEN (PRODUCT DETAIL) DATA
  static const Map<String, dynamic> productDetailData = {
    "designNo": "MDSL-00282",
    "title": "LALTEN",
    "activeWeight": "9.266",

    "images": [
      "assets/local/images/jewellery.jpeg",
      "assets/local/images/Collection1.jpeg",
      "assets/local/images/Collection2.jpeg"
    ],

    "tableData": {
      "Category": "Lalten",
      "Stock ID": "MDSL-00282",
      "Gross Wt": "9.266",
      "Less Wt": "0.000",
      "Net Wt": "9.266",
      "Size": "-",
    },

    "materialDetails": [
      {"TYPE": "GOLD 22K", "WT": "9.266", "LESS": "0.000"},
      {"TYPE": "STONE", "WT": "0.000", "LESS": "0.000"},
    ]
  };

  // [BACKEND_REQUIRED_HERE #5]
  // [Logic: Sync cart with user account (MongoDB/Firebase) for cross-device access]
  // 5. CART SCREEN: Items Data
  static List<Map<String, dynamic>> cartItems = [
    {
      "categoryName": "Plain Jewellery",
      "totalWt": "10.399",
      "pcs": "1",
      "designCode": "NSPN-03160",
      "grossWt": "10.399",
      "netWt": "10.399",
      "purity": "75.5",
      "lessWt": "0.000",
      "imageUrl": "https://agrawaljewellers.in/assets/images/product/gold-necklace.jpg"
    },
    {
      "categoryName": "Antique Bangles",
      "totalWt": "45.500",
      "pcs": "2",
      "designCode": "ANT-BNG-99",
      "grossWt": "46.200",
      "netWt": "45.500",
      "purity": "22K",
      "lessWt": "0.700",
      "imageUrl": "https://agrawaljewellers.in/assets/images/product/bangles.jpg"
    },
    {
      "categoryName": "Diamond Ring",
      "totalWt": "4.200",
      "pcs": "1",
      "designCode": "DR-5542",
      "grossWt": "4.500",
      "netWt": "4.200",
      "purity": "18K",
      "lessWt": "0.300",
      "imageUrl": "https://agrawaljewellers.in/assets/images/product/ring.jpg"
    },
    {
      "categoryName": "Gold Chain",
      "totalWt": "12.000",
      "pcs": "1",
      "designCode": "CH-102",
      "grossWt": "12.000",
      "netWt": "12.000",
      "purity": "22K",
      "lessWt": "0.000",
      "imageUrl": "https://agrawaljewellers.in/assets/images/product/chain.jpg"
    },
  ];

  // [UI_LOGIC_MARKER]: Mathematical logic to derive totals in CartProvider
  // 6. CART SCREEN: Summary Data
  static Map<String, String> cartSummary = {
    "totalGross": "73.099",
    "totalNet": "72.099",
    "totalPcs": "5"
  };

  // [UI_LOGIC_MARKER]: Real-time bottom bar state management (Total & Count)
  // 7. NAVIGATION: Bottom Bar & Items
  static const Map<String, dynamic> bottomBarData = {
    "totalValue": "10.399",
    "cartCount": 1,
  };

  static List<Map<String, dynamic>> navItems = [
    {"icon": Icons.home, "label": "HOME", "id": "home"},
    {"icon": Icons.shopping_cart, "label": "CART", "id": "cart"},
    {"icon": Icons.chat, "label": "WHATSAPP", "id": "chat"},
  ];

  // [BACKEND_REQUIRED_HERE #6]
  // [Logic: Fetch authenticated user data after login]
  // 8. PROFILE SCREEN DATA
  static const Map<String, dynamic> profileData = {
    "userName": "Karan",
    "companyName": "Agrawal Jewellers ",
  };

  // Tracking initialization logic
  static void initialize() {
    debugPrint("BACKEND_POINT_#1: Market Rates Ready");
    debugPrint("BACKEND_POINT_#4: Product Catalog Loaded");
    debugPrint("BACKEND_POINT_#5: User Cart Initialized");
  }
}