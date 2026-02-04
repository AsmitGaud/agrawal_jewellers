import 'package:flutter/material.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);
    const Color iconBgColor = Color(0xFF5DB3F1);

    // [BACKEND_REQUIRED_HERE #1]
    // [Logic: Dynamic count for 'Running' orders or notifications can be fetched here]
    final List<Map<String, dynamic>> actions = [
      {"icon": Icons.inventory_2_outlined, "label": "All Orders"},
      {"icon": Icons.star_outline, "label": "Running"},
      {"icon": Icons.person_outline, "label": "Profile"},
      {"icon": Icons.logout, "label": "Logout"},
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Check for Tablet/Desktop width
        bool isWide = constraints.maxWidth > 768;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isWide ? 40 : 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: actions.map((action) {
                  return Expanded(
                    child: InkWell(
                      // [BACKEND_REQUIRED_HERE #2]
                      // [Logic: Navigation to different features or Logout API trigger]
                      onTap: () {
                        debugPrint("BACKEND_POINT_#2: User clicked on ${action['label']}");
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // 1. Icon Circle
                            _buildIconCircle(action['icon'], iconBgColor, isWide),

                            const SizedBox(height: 10),

                            // 2. Text Label
                            Flexible(
                              child: Text(
                                action['label'],
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: isWide ? 14 : 11,
                                  fontWeight: FontWeight.w600,
                                  color: primaryColor,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  // [UI_LOGIC_MARKER]: Scalable icon container logic based on 'isWide'
  Widget _buildIconCircle(IconData icon, Color bgColor, bool isWide) {
    double size = isWide ? 70 : 50;
    double iconSize = isWide ? 32 : 24;

    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: iconSize,
      ),
    );
  }
}