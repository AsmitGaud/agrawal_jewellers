import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/profile_provider/profile_provider.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF323B8B);

    // [BACKEND_REQUIRED_HERE #1]
    // [Logic: Listening to ProfileProvider for real-time user data updates]
    final provider = context.watch<ProfileProvider>();

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Device breakpoint logic (768px)
        bool isWide = constraints.maxWidth > 768;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(
                  horizontal: isWide ? 40 : 16,
                  vertical: 15
              ),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(color: const Color(0xFFF0F0F0), width: 1),
              ),
              child: isWide
                  ? _buildTabletHeader(provider, primaryBlue)
                  : _buildMobileHeader(provider, primaryBlue),
            ),
          ),
        );
      },
    );
  }

  // --- MOBILE LAYOUT ---
  Widget _buildMobileHeader(ProfileProvider provider, Color primary) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildAvatar(provider, primary, 35),
        const SizedBox(height: 16),
        _buildUserInfo(provider, primary, isCentered: true),
      ],
    );
  }

  // --- TABLET LAYOUT ---
  Widget _buildTabletHeader(ProfileProvider provider, Color primary) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildAvatar(provider, primary, 45),
        const SizedBox(width: 25),
        Expanded(
          child: _buildUserInfo(provider, primary, isCentered: false),
        ),
      ],
    );
  }

  // Avatar Widget Logic
  Widget _buildAvatar(ProfileProvider provider, Color primary, double radius) {
    // [UI_LOGIC_MARKER]: Initial letter extraction logic
    String initial = provider.userName.isNotEmpty ? provider.userName[0].toUpperCase() : "U";

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: primary.withOpacity(0.1), width: 4),
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: primary,
        child: Text(
          initial,
          style: TextStyle(
              color: Colors.white,
              fontSize: radius * 0.7,
              fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }

  // User Info Section
  Widget _buildUserInfo(ProfileProvider provider, Color primary, {required bool isCentered}) {
    // [BACKEND_REQUIRED_HERE #2]
    // [Logic: Dynamic data binding for User Name and Company]
    debugPrint("BACKEND_POINT_#2: Rendering Info for User: ${provider.userName}");

    return Column(
      crossAxisAlignment: isCentered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          // [UI_LOGIC_MARKER]: Formatting name to uppercase for premium branding
          provider.userName.toUpperCase(),
          textAlign: isCentered ? TextAlign.center : TextAlign.start,
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: primary,
              letterSpacing: 1.2
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            provider.companyName,
            textAlign: isCentered ? TextAlign.center : TextAlign.start,
            style: const TextStyle(
                fontSize: 13,
                color: Colors.blueGrey,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}