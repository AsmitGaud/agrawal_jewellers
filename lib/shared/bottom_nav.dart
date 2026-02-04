import 'package:agrawal_jewellers/features/cart/cart_screen.dart';
import 'package:flutter/material.dart';
import '../data/models/whatsapp_helper.dart';
import '../features/home/home_screen.dart';

class BottomNav extends StatelessWidget {
  final double total;
  final int count;

  const BottomNav({
    super.key,
    required this.total,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF323B8B);

    return Material(
      elevation: 10,
      child: Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200, width: 0.5)),
        ),
        child: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              // [UI_LOGIC_MARKER]: Responsive height and scaling logic
              bool isWide = constraints.maxWidth > 768;

              return SizedBox(
                height: isWide ? 85 : 70,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // 1. Home
                    _buildNavBtn(
                      icon: Icons.home_filled,
                      label: "HOME",
                      color: primaryBlue,
                      isWide: isWide,
                      onTap: () {
                        // [UI_LOGIC_MARKER]: Clean navigation - Removing all routes to go Home
                        debugPrint("UI_LOGIC: Navigating to HomeScreen (Clearing Stack)");
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const HomeScreen()),
                              (route) => false,
                        );
                      },
                    ),

                    // 2. Cart
                    _buildNavBtn(
                      icon: Icons.shopping_bag_outlined,
                      label: "CART",
                      color: Colors.grey.shade700,
                      isWide: isWide,
                      count: count,
                      onTap: () {
                        // [UI_LOGIC_MARKER]: Duplicate screen prevention check
                        if (context.widget is! CartScreen) {
                          debugPrint("UI_LOGIC: Navigating to CartScreen");
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const CartScreen()),
                                (route) => route.isFirst,
                          );
                        }
                      },
                    ),

                    // 3. Weight Section
                    Flexible(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // [BACKEND_REQUIRED_HERE #1]
                          // [Logic: Real-time total weight formatting from global Cart State]
                          Text(
                            total.toStringAsFixed(3),
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: isWide ? 20 : 16,
                              color: Colors.black,
                            ),
                          ),
                          const Text(
                            "TOTAL WT",
                            style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    // 4. WhatsApp
                    _buildWhatsAppBtn(isWide),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // --- Helpers ---
  Widget _buildNavBtn({
    required IconData icon,
    required String label,
    required Color color,
    required bool isWide,
    required VoidCallback onTap,
    int count = 0,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: color, size: isWide ? 28 : 24),
                // [UI_LOGIC_MARKER]: Dynamic badge display logic
                if (count > 0)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: Text(count.toString(), style: const TextStyle(fontSize: 7, color: Colors.white)),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 9, color: color, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildWhatsAppBtn(bool isWide) {
    return InkWell(
      // [BACKEND_REQUIRED_HERE #2]
      // [Logic: Dynamic WhatsApp number and custom pre-filled message based on Cart items]
      onTap: () {
        debugPrint("BACKEND_POINT_#2: Launching WhatsApp API with dynamic message");
        WhatsAppHelper.openWhatsApp(phone: "919876543210", message: "Hi! I'm interested in these items...");
      },
      child: Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/WhatsApp.svg/1024px-WhatsApp.svg.png',
        height: isWide ? 32 : 28,
        // [UI_LOGIC_MARKER]: Image loading fallback
        errorBuilder: (c, e, s) => const Icon(Icons.chat, color: Colors.green),
      ),
    );
  }
}