import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class BannerCarousel extends StatelessWidget {
  final List<String> images;

  const BannerCarousel({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    // [UI_LOGIC_MARKER]: Initial check to show loader if list is empty
    if (images.isEmpty) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF323B8B))),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Device width detection
        bool isWide = constraints.maxWidth > 768;

        // [UI_LOGIC_MARKER]: Responsive Aspect Ratio and UI adjustments
        double responsiveAspectRatio = isWide ? 21 / 9 : 16 / 9;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    aspectRatio: responsiveAspectRatio,
                    viewportFraction: isWide ? 0.85 : 1.0,
                    autoPlay: true,
                    enlargeCenterPage: isWide,
                    autoPlayInterval: const Duration(seconds: 5),
                    autoPlayCurve: Curves.fastOutSlowIn,
                  ),
                  items: images.map((imagePath) {
                    return Builder(
                      builder: (BuildContext context) {
                        return InkWell(
                          // [BACKEND_REQUIRED_HERE #1]
                          // [Logic: Banner click par kisi specific category ya offer page par jana]
                          onTap: () {
                            debugPrint("BACKEND_POINT_#1: Banner Clicked. Redirecting to Promo/Category Page.");
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            margin: EdgeInsets.symmetric(
                                horizontal: isWide ? 10 : 0,
                                vertical: isWide ? 10 : 0
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(isWide ? 15 : 0),
                              boxShadow: isWide ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                )
                              ] : null,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(isWide ? 15 : 0),
                              child: Image.asset(
                                imagePath,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.broken_image, size: 40),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 10),
                // [UI_LOGIC_MARKER]: Generating dynamic dots based on image list length
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: images.asMap().entries.map((entry) {
                    return Container(
                      width: 8.0,
                      height: 8.0,
                      margin: const EdgeInsets.symmetric(horizontal: 4.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF323B8B),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}