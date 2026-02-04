import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/dummy _database.dart';
import '../../../providers/product_card_screen/product_card_details_provider.dart';

class ProductSlider extends StatefulWidget {
  const ProductSlider({super.key});

  @override
  State<ProductSlider> createState() => _ProductSliderState();
}

class _ProductSliderState extends State<ProductSlider> {
  final PageController _pageController = PageController();
  final TransformationController _transformationController = TransformationController();

  late List<String> _imageList;
  bool _isZooming = false;

  @override
  void initState() {
    super.initState();
    // [BACKEND_REQUIRED_HERE #1]
    // [Logic: Fetch product images from database or API based on product ID]
    debugPrint("BACKEND_POINT_#1: Fetching product image list from Dummy_Database");
    _imageList = Dummy_Database.productDetailData['images'] ?? [];
  }

  @override
  void dispose() {
    _pageController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  // [UI_LOGIC_MARKER]: Amazon Style Double Tap Zoom Logic calculation
  void _handleDoubleTap(Offset localPosition) {
    if (_transformationController.value != Matrix4.identity()) {
      _transformationController.value = Matrix4.identity();
      setState(() => _isZooming = false);
    } else {
      final double x = localPosition.dx;
      final double y = localPosition.dy;
      // 3x zoom calculation
      _transformationController.value = Matrix4.identity()
        ..translate(-x * 2, -y * 2)
        ..scale(3.0);
      setState(() => _isZooming = true);
      debugPrint("UI_LOGIC: Image zoomed via double tap");
    }
  }

  @override
  Widget build(BuildContext context) {
    // [BACKEND_REQUIRED_HERE #2]
    // [Logic: Listen to Provider for real-time index updates]
    final detailProvider = context.watch<ProductDetailProvider>();

    return LayoutBuilder(
      builder: (context, constraints) {
        // [UI_LOGIC_MARKER]: Responsive height calculation
        bool isWide = constraints.maxWidth > 768;
        double sliderHeight = isWide ? 550 : MediaQuery.of(context).size.height * 0.5;

        return Column(
          children: [
            SizedBox(
              height: sliderHeight,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    // [UI_LOGIC_MARKER]: Disable swipe while zooming to avoid navigation conflict
                    physics: _isZooming ? const NeverScrollableScrollPhysics() : const BouncingScrollPhysics(),
                    itemCount: _imageList.length,
                    onPageChanged: (index) {
                      // [BACKEND_REQUIRED_HERE #3]
                      // [Logic: Update global state index when user swipes]
                      debugPrint("BACKEND_POINT_#3: Page changed to index $index");
                      detailProvider.setIndicatorIndex(index);
                      _transformationController.value = Matrix4.identity();
                      setState(() => _isZooming = false);
                    },
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onDoubleTapDown: (details) => _handleDoubleTap(details.localPosition),
                        onDoubleTap: () {},
                        child: InteractiveViewer(
                          transformationController: _transformationController,
                          clipBehavior: Clip.none,
                          minScale: 1.0,
                          maxScale: 5.0,
                          panEnabled: _isZooming,
                          scaleEnabled: true,
                          // [UI_LOGIC_MARKER]: Managing zoom state based on pinch gestures
                          onInteractionStart: (details) {
                            if (details.pointerCount >= 2) {
                              setState(() => _isZooming = true);
                            }
                          },
                          onInteractionUpdate: (details) {
                            if (details.scale != 1.0 && !_isZooming) {
                              setState(() => _isZooming = true);
                            }
                          },
                          onInteractionEnd: (details) {
                            if (_transformationController.value.getMaxScaleOnAxis() <= 1.0) {
                              _transformationController.value = Matrix4.identity();
                              setState(() => _isZooming = false);
                            }
                          },
                          child: Center(
                            child: Hero(
                              tag: 'product_image_$index',
                              child: Image.asset(
                                _imageList[index],
                                fit: BoxFit.contain,
                                width: double.infinity,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  Positioned(
                    top: 20,
                    right: 20,
                    child: _buildCounter(detailProvider.currentImageIndex + 1),
                  ),
                ],
              ),
            ),
            _buildIndicators(detailProvider),
          ],
        );
      },
    );
  }

  Widget _buildCounter(int current) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text("$current / ${_imageList.length}",
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildIndicators(ProductDetailProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_imageList.length, (index) {
          // [UI_LOGIC_MARKER]: Indicator selection logic
          bool isSelected = provider.currentImageIndex == index;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 6,
            width: isSelected ? 18 : 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: isSelected ? const Color(0xFF323B8B) : Colors.grey.shade300,
            ),
          );
        }),
      ),
    );
  }
}