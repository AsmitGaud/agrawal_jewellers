import 'package:flutter/material.dart';

class ProfileMenuSettings extends StatelessWidget {
  const ProfileMenuSettings({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);
    const Color headerBg = Color(0xFFF4F7FF);

    // [BACKEND_REQUIRED_HERE #1]
    // [Logic: Dynamic menu items fetch karna (e.g. Admin controls agar user staff hai)]
    final List<Map<String, dynamic>> menuData = [
      {
        "header": "MY ACCOUNT",
        "items": ["Change Password", "Delete Account"]
      },
      {
        "header": "SHARE",
        "items": ["Share App", "Share your Experience"]
      },
      {
        "header": "MORE",
        "items": ["Terms & Conditions", "Privacy Policy"]
      }
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: 768px threshold for responsive switching
        bool isWide = constraints.maxWidth > 768;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: isWide
                ? _buildTabletGrid(menuData, primaryColor, headerBg)
                : _buildMobileList(menuData, primaryColor, headerBg),
          ),
        );
      },
    );
  }

  // --- MOBILE LAYOUT ---
  Widget _buildMobileList(List data, Color primary, Color bg) {
    return Column(
      children: data.map((section) => _buildSection(section, primary, bg)).toList(),
    );
  }

  // --- TABLET LAYOUT ---
  Widget _buildTabletGrid(List data, Color primary, Color bg) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: data.map((section) {
        return SizedBox(
          // [UI_LOGIC_MARKER]: Dynamic width calculation for 2-column grid
          width: 580,
          child: _buildSection(section, primary, bg),
        );
      }).toList(),
    );
  }

  // Common Section Builder
  Widget _buildSection(Map section, Color primary, Color bg) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            section['header'],
            style: TextStyle(
              color: primary,
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 1.2,
            ),
          ),
        ),
        ...section['items'].map<Widget>((item) {
          return Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
            ),
            child: ListTile(
              // [BACKEND_REQUIRED_HERE #2]
              // [Logic: Routing logic for different settings pages]
              onTap: () {
                debugPrint("BACKEND_POINT_#2: Navigating to page for item: $item");
              },
              leading: _getIconForItem(item, primary),
              title: Flexible(
                child: Text(
                  item,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ),
          );
        }).toList(),
        const SizedBox(height: 15),
      ],
    );
  }

  // [UI_LOGIC_MARKER]: Icon mapping based on string title
  Widget _getIconForItem(String item, Color color) {
    IconData icon;
    switch (item) {
      case "Change Password": icon = Icons.lock_outline; break;
      case "Delete Account": icon = Icons.delete_outline; break;
      case "Share App": icon = Icons.share_outlined; break;
      case "Share your Experience": icon = Icons.rate_review_outlined; break;
      case "Terms & Conditions": icon = Icons.description_outlined; break;
      case "Privacy Policy": icon = Icons.security_outlined; break;
      default: icon = Icons.info_outline;
    }
    return Icon(icon, color: color.withOpacity(0.7), size: 20);
  }
}