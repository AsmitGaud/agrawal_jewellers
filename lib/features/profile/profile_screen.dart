import 'package:agrawal_jewellers/features/profile/widgets/quick_action%20Grid.dart';
import 'package:flutter/material.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_menu_settings.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);
    const Color bgColor = Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black, size: 28),
            // [UI_LOGIC_MARKER]: Screen navigation (Closing profile)
            onPressed: () {
              debugPrint("UI_LOGIC: User closed ProfileScreen");
              Navigator.pop(context);
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // [UI_LOGIC_MARKER]: Breakpoint logic for Tablet (>768px)
            bool isWide = constraints.maxWidth > 768;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                      horizontal: isWide ? 40 : 16,
                      vertical: 20
                  ),
                  child: isWide
                      ? _buildTabletLayout()
                      : _buildMobileLayout(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // --- MOBILE LAYOUT ---
  Widget _buildMobileLayout() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // [BACKEND_REQUIRED_HERE #1]
        // [Logic: User personal & business data loading]
        ProfileHeader(),
        SizedBox(height: 30),

        // [BACKEND_REQUIRED_HERE #2]
        // [Logic: Fetching running orders count or status]
        QuickActionsGrid(),

        SizedBox(height: 35),
        ProfileMenuSettings(),
        _VersionInfo(),
      ],
    );
  }

  // --- TABLET LAYOUT ---
  Widget _buildTabletLayout() {
    return const Column(
      children: [
        ProfileHeader(),
        SizedBox(height: 40),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: QuickActionsGrid(),
            ),
            SizedBox(width: 50),
            Expanded(
              flex: 6,
              child: Column(
                children: [
                  ProfileMenuSettings(),
                  // [BACKEND_REQUIRED_HERE #3]
                  // [Logic: Version checking from PackageInfo or Remote Config]
                  _VersionInfo(),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _VersionInfo extends StatelessWidget {
  const _VersionInfo();

  @override
  Widget build(BuildContext context) {
    debugPrint("BACKEND_POINT_#3: Displaying Build Version 2025.10.1");
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 60),
      child: Center(
        child: Text(
          "Version No. 2025.10.1 (Build No. 14)",
          style: TextStyle(
            color: Colors.grey,
            fontSize: 13,
            letterSpacing: 0.8,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}