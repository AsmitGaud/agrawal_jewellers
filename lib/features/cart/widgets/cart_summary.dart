import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/cart_screen/cart_provider.dart';

class CartSummary extends StatelessWidget {
  final bool isTab;

  const CartSummary({
    super.key,
    required this.isTab,
  });

  @override
  Widget build(BuildContext context) {
    // [BACKEND_REQUIRED_HERE #1]
    // [Logic: Watch real-time cart data/totals from Provider]
    debugPrint("BACKEND_POINT_#1: Watching live cart summary from CartProvider");

    final summary = context.watch<CartProvider>().summary;
    final primaryColor = const Color(0xFF323B8B);

    return Container(
      padding: EdgeInsets.fromLTRB(
          20,
          isTab ? 25 : 15,
          20,
          // [UI_LOGIC_MARKER]: Device specific bottom padding (Notch handling)
          isTab ? 25 : (MediaQuery.of(context).padding.bottom + 10)
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: isTab ? BorderRadius.circular(15) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Total Net Weight",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: isTab ? 15 : 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      // [UI_LOGIC_MARKER]: Formatting weight display
                      "${summary['totalNet'] ?? '0.00'} gms",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: isTab ? 24 : 18,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 16),

              Flexible(
                flex: 0,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    padding: EdgeInsets.symmetric(
                      horizontal: isTab ? 45 : 25,
                      vertical: isTab ? 20 : 12,
                    ),
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    // [BACKEND_REQUIRED_HERE #2]
                    // [Logic: Trigger order placement API/Process]
                    debugPrint("BACKEND_POINT_#2: Placing order via CartProvider API call");
                    context.read<CartProvider>().placeOrder();
                  },
                  child: Text(
                    "PLACE ORDER",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                      fontSize: isTab ? 16 : 14,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}