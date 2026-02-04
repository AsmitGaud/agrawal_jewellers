import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/cart_screen/cart_provider.dart';
import '../../product/product_screen.dart';

class CartItemsCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final int index;
  final bool isTab;

  const CartItemsCard({
    super.key,
    required this.item,
    required this.index,
    required this.isTab,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF323B8B);

    return InkWell(
      // [UI_LOGIC_MARKER]: Navigation to detail screen
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProductCardScreen()),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: isTab ? 20 : 12,
            vertical: 8
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ],
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            _buildHeader(context, primaryColor),
            _buildBody(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Color primaryColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              item['categoryName']?.toUpperCase() ?? "JEWELLERY",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: primaryColor,
                fontSize: isTab ? 15 : 13,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(width: 8),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "${item['netWt']} g",
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                ),
                Container(
                  height: 15, width: 1,
                  color: Colors.grey.shade300,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                ),
                DropdownButtonHideUnderline(
                  child: SizedBox(
                    height: 20,
                    child: DropdownButton<int>(
                      value: int.tryParse(item['pcs'].toString()) ?? 1,
                      icon: const Icon(Icons.arrow_drop_down, size: 18),
                      onChanged: (val) {
                        // [BACKEND_REQUIRED_HERE #1]
                        // [Logic: Update item quantity in database/provider]
                        debugPrint("BACKEND_POINT_#1: Updating quantity to $val for item at index $index");
                        context.read<CartProvider>().updateQuantity(index, val!);
                      },
                      items: List.generate(10, (i) => i + 1)
                          .map((v) => DropdownMenuItem(
                        value: v,
                        child: Text("$v Pcs", style: const TextStyle(fontSize: 13)),
                      )).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // [UI_LOGIC_MARKER]: Image handling with fallback
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item['imageUrl'],
              width: isTab ? 100 : 80,
              height: isTab ? 100 : 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 80, height: 80, color: Colors.grey[100],
                child: const Icon(Icons.image_not_supported, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['designCode'] ?? "Code N/A",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isTab ? 18 : 16,
                  ),
                ),
                const SizedBox(height: 8),

                Wrap(
                  spacing: 20,
                  runSpacing: 8,
                  children: [
                    _detailItem("Gross Wt", "${item['grossWt']} g"),
                    _detailItem("Net Wt", "${item['netWt']} g"),
                    if (isTab) _detailItem("Purity", "22K Gold"),
                  ],
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              // [BACKEND_REQUIRED_HERE #2]
              // [Logic: Delete item from cart database/API]
              debugPrint("BACKEND_POINT_#2: Removing item ${item['designCode']} from cart");
            },
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            tooltip: "Remove from cart",
          ),
        ],
      ),
    );
  }

  Widget _detailItem(String label, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        Text(val, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      ],
    );
  }
}