import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/cart_screen/cart_provider.dart';

class CartGroupHeader extends StatelessWidget {
  const CartGroupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF323B8B);
    const Color highlightBlue = Color(0xFF5DB3F1);

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Screen size detection for responsiveness
        bool isWide = constraints.maxWidth > 768;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 24 : 16,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 5,
                offset: const Offset(0, 2),
              )
            ],
            border: const Border(
              bottom: BorderSide(color: Color(0xFFF0F0F0), width: 1),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Flexible(
                child: Text(
                  "GROUP BY : ",
                  style: TextStyle(
                    fontSize: isWide ? 16 : 14,
                    fontWeight: FontWeight.bold,
                    color: primaryBlue,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Consumer<CartProvider>(
                builder: (context, provider, child) {
                  // [BACKEND_REQUIRED_HERE #1]
                  // [Logic: Current filter value read karna provider se]
                  debugPrint("BACKEND_POINT_#1: Reading selected filter from CartProvider");

                  return Container(
                    height: isWide ? 40 : 35,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: highlightBlue,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: highlightBlue.withOpacity(0.3),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: provider.selectedFilter,
                        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 22),
                        dropdownColor: highlightBlue,
                        elevation: 4,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        onChanged: (String? newValue) {
                          // [UI_LOGIC_MARKER]: Null check before updating
                          if (newValue != null) {
                            // [BACKEND_REQUIRED_HERE #2]
                            // [Logic: User selection ko backend ya state mein update karna]
                            debugPrint("BACKEND_POINT_#2: Updating filter to $newValue in CartProvider");
                            provider.updateFilter(newValue);
                          }
                        },
                        items: ['Category', 'Metal', 'Purity'].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}