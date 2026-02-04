import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/home_screen/home_provider.dart';
import '../../shared/app_bar.dart';
import '../../shared/bottom_nav.dart';
import 'package:agrawal_jewellers/features/home/widgets/banner_carousel.dart';
import 'package:agrawal_jewellers/features/home/widgets/collections_card.dart';
import 'package:agrawal_jewellers/features/home/widgets/rate_row.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);
    const Color bgColor = Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: Consumer<HomeProvider>(
          builder: (context, provider, child) {

            // [BACKEND_REQUIRED_HERE #1]
            if (provider.isLoading) {
              debugPrint("BACKEND_POINT_#1: Home Data loading state active.");
              return const Center(
                child: CircularProgressIndicator(color: primaryColor),
              );
            }

            return LayoutBuilder(
              builder: (context, constraints) {
                bool isWide = constraints.maxWidth > 768;

                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: RefreshIndicator(
                      color: primaryColor,
                      // --- FIXED LOGIC START ---
                      onRefresh: () async {
                        // [BACKEND_REQUIRED_HERE #2]
                        debugPrint("BACKEND_POINT_#2: Manual Refresh Triggered.");

                        // Error Fix: Ise try-catch mein lena best practice hai
                        try {
                          await provider.loadHomeData();
                        } catch (e) {
                          debugPrint("Error loading data: $e");
                        }
                      },
                      // --- FIXED LOGIC END ---
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: isWide
                            ? _buildTabletLayout(provider, primaryColor)
                            : _buildMobileLayout(provider, primaryColor),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: const BottomNav(count: 2, total: 10.399),
    );
  }

  // --- MOBILE LAYOUT ---
  Widget _buildMobileLayout(HomeProvider provider, Color primaryColor) {
    return Column(
      children: [
        BannerCarousel(images: provider.banners),
        const SizedBox(height: 10),

        _sectionHeader("LIVE RATES"),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: provider.goldRates.map((rate) => RateRow(data: rate)).toList(),
          ),
        ),

        const SizedBox(height: 20),
        _sectionHeader("OUR COLLECTIONS"),

        // [BACKEND_REQUIRED_HERE #3]
        ...provider.collections.map((col) {
          debugPrint("BACKEND_POINT_#3: Building Collection: ${col['title']}");
          return CollectionsCard(data: col);
        }).toList(),

        const SizedBox(height: 20),
      ],
    );
  }

  // --- TABLET LAYOUT ---
  Widget _buildTabletLayout(HomeProvider provider, Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          BannerCarousel(images: provider.banners),
          const SizedBox(height: 25),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _sectionHeader("LIVE RATES"),
                    ...provider.goldRates.map((rate) => RateRow(data: rate)).toList(),
                  ],
                ),
              ),
              const SizedBox(width: 30),
              Expanded(
                flex: 6,
                child: Column(
                  children: [
                    _sectionHeader("OUR COLLECTIONS"),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 1.2,
                      ),
                      itemCount: provider.collections.length,
                      itemBuilder: (context, index) => CollectionsCard(data: provider.collections[index]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF323B8B))),
      ),
    );
  }
}