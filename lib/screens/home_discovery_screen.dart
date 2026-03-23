import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'booking_checkout_screen.dart';
import 'categories_screen.dart';
import '../core/services/mock_data_service.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeDiscoveryScreen extends StatelessWidget {
  const HomeDiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: AppBar(
              backgroundColor: AppColors.backgroundLight.withOpacity(0.8),
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              centerTitle: false,
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.home_repair_service, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 8),
                  const Text("HomeHero", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.slate900)),
                ],
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.notifications_outlined, color: AppColors.slate600),
                  onPressed: () {},
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuCrsGVSB7lTH-CZA7nx1V5uc2TrZG6IS7kPwCT6Tyd2o7PbsjoWWnvcweLiRuTfzAQd81MRgg02KMhL2XlxN2M675lBxF3x8LfAVLZDa9MOJrNupvtG5RB2QAB-ryP4YKBz0uGf1K0dJE26-VVhBWPrdkNvN-omPopG0Rx58twY5rWr7Gyf_HfnbMTXVm2lvYAN3wWm-rgWzZXMPXq6OLNl2IJ-Uz_Nw4OEn0JnT1dWbjJYzvYMyYL8M9xFb7E414evDdIaCnZklw"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: kToolbarHeight + 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: _buildSearchBox(context),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildHeroBanner(context),
            ),
            _buildCategories(context),
            // Removed professionals section as per user request for auto-assignment
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBox(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: TextField(
        onSubmitted: (value) {
          if (value.isNotEmpty) {
            final pro = MockDataService().getProfessionals(query: value).firstOrNull ?? 
                        MockDataService().getFeatured().first;
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BookingCheckoutScreen(professional: pro)),
            );
          }
        },
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: "What service do you need today?",
          hintStyle: GoogleFonts.publicSans(color: AppColors.slate400),
          prefixIcon: const Icon(Icons.search, color: AppColors.primary),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xFF1E40AF)], // Vibrant blue
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Opacity(
              opacity: 0.15,
              child: const Icon(Icons.stars_rounded, size: 200, color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Get 20% Off", style: GoogleFonts.publicSans(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                const SizedBox(height: 4),
                Text("On your first home cleaning booking.", style: GoogleFonts.publicSans(color: Colors.white.withOpacity(0.9), fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final pro = MockDataService().getProfessionals(category: "Cleaner").firstOrNull ?? 
                                MockDataService().getFeatured().first;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingCheckoutScreen(professional: pro),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text("Claim Now", style: GoogleFonts.publicSans(fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(BuildContext context) {
    final categories = [
      {"icon": Icons.plumbing, "label": "Plumbing", "category": "Plumber"},
      {"icon": Icons.cleaning_services, "label": "Cleaning", "category": "Cleaner"},
      {"icon": Icons.electrical_services, "label": "Electrical", "category": "Electrician"},
      {"icon": Icons.construction, "label": "Handyman", "category": "Handyman"},
      {"icon": Icons.format_paint, "label": "Painting", "category": "Painter"},
      {"icon": Icons.grass, "label": "Gardening", "category": "Gardening"},
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Categories", style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.slate900)),
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CategoriesScreen()));
                },
                child: Text("View All", style: GoogleFonts.publicSans(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  final category = categories[index]["category"] as String;
                  final pro = MockDataService().getProfessionals(category: category).firstOrNull ?? 
                              MockDataService().getFeatured().first;
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context) => BookingCheckoutScreen(professional: pro),
                    ),
                  );
                },
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(categories[index]["icon"] as IconData, color: AppColors.primary, size: 30),
                    ),
                    const SizedBox(height: 8),
                    Text(categories[index]["label"] as String, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.slate600)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Professionals section removed as per user request
}
