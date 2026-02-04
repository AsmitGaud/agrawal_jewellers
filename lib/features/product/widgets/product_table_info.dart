import 'package:flutter/material.dart';

class InfoTable extends StatelessWidget {
  final Map<String, String> data;
  const InfoTable({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Device width check for responsive typography and spacing
        bool isWide = constraints.maxWidth > 768;

        // [BACKEND_REQUIRED_HERE #1]
        // [Logic: Dynamic data check - Agar backend se empty map aaye toh placeholder dikhana]
        if (data.isEmpty) {
          debugPrint("BACKEND_POINT_#1: Product specification map is empty.");
          return const Center(child: Text("No specifications available"));
        }

        return Column(
          children: data.entries.map((e) {
            // [UI_LOGIC_MARKER]: Identifying current row for debug tracking
            debugPrint("BACKEND_POINT_#2: Rendering Spec Row - ${e.key}: ${e.value}");

            return Container(
              padding: EdgeInsets.symmetric(
                vertical: isWide ? 16 : 12,
                horizontal: isWide ? 8 : 0,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade200, width: 0.8),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Label Section
                  Expanded(
                    flex: 2,
                    child: Text(
                      e.key,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                        fontSize: isWide ? 16 : 14,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // 2. Value Section
                  Expanded(
                    flex: 3,
                    child: Text(
                      e.value,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                        fontSize: isWide ? 16 : 14,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }
}