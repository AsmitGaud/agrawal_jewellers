import 'package:flutter/material.dart';
import '../../../shared/bottom_nav.dart';

class ProductBottomAction extends StatelessWidget {
  const ProductBottomAction({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF323B8B);
    const Color highlightBlue = Color(0xFF5DB3F1);

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Tablet check for responsive design switch
        bool isWide = constraints.maxWidth > 768;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isWide ? 40 : 16,
                        vertical: 12,
                      ),
                      // [UI_LOGIC_MARKER]: Conditional layout selection
                      child: isWide
                          ? _buildTabletLayout(primaryBlue, highlightBlue)
                          : _buildMobileLayout(primaryBlue, highlightBlue),
                    ),
                  ),
                ),
                // [BACKEND_REQUIRED_HERE #1]
                // [Logic: Fetch global cart count/total weight from CartProvider]
                const BottomNav(count: 2, total: 10.399),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- PHONE LAYOUT ---
  Widget _buildMobileLayout(Color primary, Color highlight) {
    return Row(
      children: [
        _actionButton(
          onPressed: () {
            // [BACKEND_REQUIRED_HERE #2]
            // [Logic: API call to add item to user's Wishlist/Shortlist]
            debugPrint("BACKEND_POINT_#2: Shortlisting product via API");
          },
          label: "SHORTLIST",
          bgColor: const Color(0xFFF0F0F0),
          textColor: primary,
          flex: 1,
        ),
        const SizedBox(width: 12),
        _actionButton(
          onPressed: () {
            // [BACKEND_REQUIRED_HERE #3]
            // [Logic: API call to add product to Cart and update Provider]
            debugPrint("BACKEND_POINT_#3: Adding product to Cart via API");
          },
          label: "ADD TO CART",
          bgColor: highlight,
          textColor: Colors.white,
          flex: 1,
          isBold: true,
        ),
      ],
    );
  }

  // --- TABLET LAYOUT ---
  Widget _buildTabletLayout(Color primary, Color highlight) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            "Exclusive Craftsmanship. Premium Selection.",
            style: TextStyle(
              color: Colors.grey,
              fontStyle: FontStyle.italic,
              fontSize: 16,
            ),
          ),
        ),
        const SizedBox(width: 20),
        _actionButton(
          onPressed: () {
            // [BACKEND_REQUIRED_HERE #2 - Shared]
            debugPrint("BACKEND_POINT_#2: Tablet Shortlist Action");
          },
          label: "ADD TO SHORTLIST",
          bgColor: Colors.white,
          textColor: primary,
          flex: 0,
          showBorder: true,
        ),
        const SizedBox(width: 16),
        _actionButton(
          onPressed: () {
            // [BACKEND_REQUIRED_HERE #3 - Shared]
            debugPrint("BACKEND_POINT_#3: Tablet Add to Cart Action");
          },
          label: "PROCEED TO CART",
          bgColor: highlight,
          textColor: Colors.white,
          flex: 0,
          isBold: true,
        ),
      ],
    );
  }

  // Helper Widget for Buttons
  Widget _actionButton({
    required VoidCallback onPressed,
    required String label,
    required Color bgColor,
    required Color textColor,
    int flex = 1,
    bool isBold = false,
    bool showBorder = false,
  }) {
    Widget button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: showBorder ? BorderSide(color: textColor, width: 1.5) : BorderSide.none,
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          letterSpacing: 1.1,
          fontSize: 14,
        ),
      ),
    );

    // [UI_LOGIC_MARKER]: Conditional wrapping in Expanded for flex support
    return flex > 0 ? Expanded(flex: flex, child: button) : button;
  }
}