import 'package:flutter/material.dart';
import '../features/profile/profile_screen.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Responsive scaling logic for Icons and Logo
        bool isWide = constraints.maxWidth > 768;
        double iconSize = isWide ? 30.0 : 26.0;
        double logoHeight = isWide ? 60.0 : 48.0;

        return AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,

          // --- Drawer (Menu) ---
          leading: IconButton(
            icon: Icon(Icons.menu_rounded, color: primaryColor, size: iconSize),
            // [UI_LOGIC_MARKER]: Triggering Side Drawer
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),

          // --- Center Logo ---
          title: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: logoHeight),
            child: Image.asset(
              'assets/local/images/jewellery.jpeg',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                debugPrint("UI_LOGIC: Logo asset not found, showing fallback icon.");
                return const Icon(Icons.diamond_outlined, color: primaryColor, size: 30);
              },
            ),
          ),

          // --- Action Buttons ---
          actions: [
            // 1. Search Button
            _buildActionIcon(
              icon: Icons.search_rounded,
              size: iconSize,
              onTap: () {
                // [BACKEND_REQUIRED_HERE #1]
                // [Logic: Open Search Delegate or navigate to Search Screen]
                debugPrint("BACKEND_POINT_#1: Search Clicked - Opening Search Overlay");
              },
            ),

            // 2. Person (Profile) Button
            _buildActionIcon(
              icon: Icons.person_outline_rounded,
              size: iconSize,
              onTap: () {
                // [UI_LOGIC_MARKER]: Navigation to Profile Screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              },
            ),

            SizedBox(width: isWide ? 15 : 8),
          ],

          // Premium subtle divider
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Container(
              color: const Color(0xFFF0F0F0),
              height: 1.0,
            ),
          ),
        );
      },
    );
  }

  // [UI_LOGIC_MARKER]: Helper for consistent action buttons with overflow protection
  Widget _buildActionIcon({
    required IconData icon,
    required double size,
    required VoidCallback onTap
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: IconButton(
        icon: Icon(icon, color: const Color(0xFF323B8B), size: size),
        onPressed: onTap,
        splashRadius: 22,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}