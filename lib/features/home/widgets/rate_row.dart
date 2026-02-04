import 'package:flutter/material.dart';

class RateRow extends StatelessWidget {
  final Map<String, dynamic> data;

  const RateRow({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Tablet/Phone breakpoint detection
        bool isWide = constraints.maxWidth > 768;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 20 : 12,
                vertical: 8,
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: isWide ? 4 : 2,
                        child: Text(
                          // [UI_LOGIC_MARKER]: Metal name formatting to uppercase
                          (data['title'] ?? 'METAL').toString().toUpperCase(),
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: isWide ? 18 : 14,
                            color: primaryColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Flexible(
                        flex: isWide ? 6 : 3,
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            vertical: isWide ? 14 : 10,
                            horizontal: 15,
                          ),
                          decoration: BoxDecoration(
                            color: data['bgColor'] ?? const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Text(
                            // [BACKEND_REQUIRED_HERE #1]
                            // [Logic: Real-time metal rate from socket or API]
                            _getFormattedRate(),
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: isWide ? 22 : 17,
                              fontWeight: FontWeight.bold,
                              color: data['textColor'] ?? Colors.black,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Low & High Section
                  if (data['low'] != null && data['high'] != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6.0, right: 4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // [BACKEND_REQUIRED_HERE #2]
                          _buildPriceIndicator("L:", data['low'].toString(), Colors.redAccent, isWide),
                          SizedBox(width: isWide ? 40 : 25),
                          _buildPriceIndicator("H:", data['high'].toString(), Colors.green.shade700, isWide),
                        ],
                      ),
                    ),

                  const Divider(thickness: 0.8, color: Color(0xFFEEEEEE), height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Helper function to handle logs and rate formatting
  String _getFormattedRate() {
    // [UI_LOGIC_MARKER]: Handle null safety for value
    String val = data['value']?.toString() ?? '0.00';
    debugPrint("BACKEND_POINT_#1: Rendering Live Rate for ${data['title']}: $val");
    return val;
  }

  Widget _buildPriceIndicator(String label, String val, Color color, bool isWide) {
    // [BACKEND_REQUIRED_HERE #2]: Tracking L/H changes
    debugPrint("BACKEND_POINT_#2: Rendering High/Low stats: $label $val");

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: isWide ? 13 : 11)
        ),
        const SizedBox(width: 4),
        Text(
            val,
            style: TextStyle(
                color: color,
                fontSize: isWide ? 14 : 12,
                fontWeight: FontWeight.bold
            )
        ),
      ],
    );
  }
}