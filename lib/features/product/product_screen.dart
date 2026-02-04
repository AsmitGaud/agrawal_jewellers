import 'package:agrawal_jewellers/features/product/widgets/product_bottom_action.dart';
import 'package:agrawal_jewellers/features/product/widgets/product_slider.dart';
import 'package:agrawal_jewellers/features/product/widgets/product_table_info.dart';
import 'package:flutter/material.dart';
import '../../data/models/dummy _database.dart';

class ProductCardScreen extends StatelessWidget {
  const ProductCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // [BACKEND_REQUIRED_HERE #1]
    // [Logic: Fetch specific product detail by ID from Provider or API]
    final data = Dummy_Database.productDetailData;
    debugPrint("BACKEND_POINT_#1: Fetching details for Product: ${data['designNo']}");

    const Color primaryColor = Color(0xFF323B8B);
    const Color highlightBlue = Color(0xFF5DB3F1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("PRODUCT DETAILS",
            style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: primaryColor, size: 18),
          // [UI_LOGIC_MARKER]: Back navigation
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // [UI_LOGIC_MARKER]: Breakpoint for responsive layout switching
            bool isWide = constraints.maxWidth > 768;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: isWide
                    ? _buildTabletLayout(data, primaryColor, highlightBlue)
                    : _buildMobileLayout(data, primaryColor, highlightBlue),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: const ProductBottomAction(),
    );
  }

  // --- MOBILE LAYOUT ---
  Widget _buildMobileLayout(Map data, Color primary, Color highlight) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProductSlider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: _buildProductDetailsContent(data, primary, highlight),
          ),
        ],
      ),
    );
  }

  // --- TABLET LAYOUT ---
  Widget _buildTabletLayout(Map data, Color primary, Color highlight) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          flex: 5,
          child: SingleChildScrollView(child: ProductSlider()),
        ),
        Container(width: 1, color: Colors.grey.shade200),
        Expanded(
          flex: 5,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: _buildProductDetailsContent(data, primary, highlight),
          ),
        ),
      ],
    );
  }

  Widget _buildProductDetailsContent(Map data, Color primary, Color highlight) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            "Design No : ${data['designNo']}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)
        ),
        const Divider(height: 20),
        // [BACKEND_REQUIRED_HERE #2]
        // [Logic: Dynamic product name from API]
        Text(
            data['name'] ?? "LALTEN",
            style: TextStyle(color: primary, fontSize: 22, fontWeight: FontWeight.bold)
        ),
        const SizedBox(height: 15),

        Row(
          children: [
            const Text("Weight", style: TextStyle(fontSize: 16)),
            const SizedBox(width: 20),
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                    color: highlight,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(color: highlight.withOpacity(0.3), blurRadius: 4, offset: const Offset(0, 2))
                    ]
                ),
                child: Text(
                  // [BACKEND_REQUIRED_HERE #3]
                  // [Logic: Real-time weight/price mapping]
                    data['activeWeight'] ?? '0.000 gms',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)
                ),
              ),
            )
          ],
        ),

        const SizedBox(height: 30),
        Text("PRODUCT DETAILS", style: TextStyle(color: primary, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
        const SizedBox(height: 10),

        // Component: InfoTable
        InfoTable(data: data['tableData']),

        const SizedBox(height: 40),
        // [UI_LOGIC_MARKER]: Simple UI utility function for accessibility
        Center(
            child: TextButton.icon(
                onPressed: () {
                  debugPrint("UI_LOGIC: User scrolled to top.");
                },
                icon: const Icon(Icons.keyboard_arrow_up),
                label: const Text("Scroll to Top", style: TextStyle(fontWeight: FontWeight.bold))
            )
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}