import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_screen/cart_provider.dart';
import '../../shared/bottom_nav.dart';
import 'widgets/cart_group_header.dart';
import 'widgets/cart_items.dart';
import 'widgets/cart_summary.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    // [UI_LOGIC_MARKER]: Microtask ensures context is available after first frame
    Future.microtask(() {
      if (mounted) {
        // [BACKEND_REQUIRED_HERE #1]
        // [Logic: Initial API call to fetch cart items from server/local db]
        debugPrint("BACKEND_POINT_#1: Triggering loadCartData from CartProvider");
        context.read<CartProvider>().loadCartData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // [UI_LOGIC_MARKER]: Responsive width calculation
    final size = MediaQuery.of(context).size;
    final bool isWideScreen = size.width > 768;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("MY CART",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0.5,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF323B8B),
      ),
      body: SafeArea(
        left: true,
        right: true,
        bottom: isWideScreen,
        child: Consumer<CartProvider>(
          builder: (context, provider, child) {
            // [UI_LOGIC_MARKER]: Empty state handling
            if (provider.items.isEmpty) {
              return const Center(
                child: Text("Your cart is empty!",
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
              );
            }

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: isWideScreen
                    ? _buildTabletLayout(provider)
                    : _buildMobileLayout(provider),
              ),
            );
          },
        ),
      ),
      // [UI_LOGIC_MARKER]: Conditional BottomNav display
      bottomNavigationBar: !isWideScreen
          ? Consumer<CartProvider>(
        builder: (context, provider, child) {
          // [BACKEND_REQUIRED_HERE #2]
          // [Logic: Pass live total and count to BottomNav]
          debugPrint("BACKEND_POINT_#2: Passing live cart count: ${provider.items.length}");
          return BottomNav(
            total: double.tryParse(provider.summary['totalNet'] ?? '0.0') ?? 0.0,
            count: provider.items.length,
          );
        },
      )
          : null,
    );
  }

  // --- Mobile Layout ---
  Widget _buildMobileLayout(CartProvider provider) {
    return Column(
      children: [
        const CartGroupHeader(),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            itemCount: provider.items.length,
            itemBuilder: (ctx, i) => CartItemsCard(
              item: provider.items[i],
              index: i,
              isTab: false,
            ),
          ),
        ),
        CartSummary(isTab: false),
      ],
    );
  }

  // --- Tablet Layout ---
  Widget _buildTabletLayout(CartProvider provider) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              children: [
                const CartGroupHeader(),
                Expanded(
                  child: ListView.builder(
                    itemCount: provider.items.length,
                    itemBuilder: (ctx, i) => CartItemsCard(
                      item: provider.items[i],
                      index: i,
                      isTab: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CartSummary(isTab: true),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF323B8B),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        // [BACKEND_REQUIRED_HERE #3]
                        // [Logic: Checkout navigation or verification API]
                        debugPrint("BACKEND_POINT_#3: Proceed to Checkout initiated");
                      },
                      child: const Text("PROCEED TO CHECKOUT",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}