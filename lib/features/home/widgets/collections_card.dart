import 'package:flutter/material.dart';

class CollectionsCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const CollectionsCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Device detection
        bool isWide = constraints.maxWidth > 768;
        double cardHeight = isWide ? 320 : 200;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: InkWell(
              onTap: () {
                // [BACKEND_REQUIRED_HERE #1]
                debugPrint("BACKEND_POINT_#1: Navigating to Collection ID: ${data["id"]}");
                // [Logic: Navigation logic goes here]
              },
              child: Container(
                margin: EdgeInsets.symmetric(
                    horizontal: isWide ? 20 : 12,
                    vertical: 10
                ),
                height: cardHeight,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Background Image
                    Image.asset(
                      data['image'] ?? 'assets/placeholder.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported, size: 50),
                      ),
                    ),

                    // Gradient Overlay
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.black.withOpacity(0.2),
                            Colors.transparent,
                          ],
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                        ),
                      ),
                    ),

                    // Content Section
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: isWide ? 40 : 20,
                          vertical: 20
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              (data['title'] ?? 'Collection').toUpperCase(),
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isWide ? 36 : 22,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 2.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),

                          // Designs Badge
                          _buildBadge(isWide),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Separate function to keep UI clean and handle prints
  Widget _buildBadge(bool isWide) {
    // [BACKEND_REQUIRED_HERE #2]
    // Isse error nahi aayega kyunki ye method body ke andar hai
    debugPrint("BACKEND_POINT_#2: Building Badge with Design Count: ${data['designs']}");

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 24 : 14,
          vertical: isWide ? 10 : 6
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFB6C1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            data['designs'] ?? '0 DESIGNS',
            style: const TextStyle(
              color: Color(0xFF323B8B),
              fontWeight: FontWeight.bold,
              fontSize: 12, // Standard fixed or responsive font
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_forward_ios, size: 10, color: Color(0xFF323B8B)),
        ],
      ),
    );
  }
}