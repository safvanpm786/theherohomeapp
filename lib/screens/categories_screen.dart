import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'explore_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allCategories = [
      {"name": "Electrician", "icon": Icons.bolt, "color": Colors.orange},
      {"name": "Plumber", "icon": Icons.water_drop, "color": Colors.blue},
      {"name": "Cleaner", "icon": Icons.cleaning_services, "color": Colors.green},
      {"name": "Painter", "icon": Icons.format_paint, "color": Colors.red},
      {"name": "Pest Control", "icon": Icons.bug_report, "color": Colors.brown},
      {"name": "Aircon Services", "icon": Icons.ac_unit, "color": Colors.cyan},
      {"name": "Gardening", "icon": Icons.grass, "color": Colors.lightGreen},
      {"name": "Handyman", "icon": Icons.construction, "color": Colors.blueGrey},
      {"name": "Laundry", "icon": Icons.local_laundry_service, "color": Colors.indigo},
      {"name": "Carpenter", "icon": Icons.carpenter, "color": Colors.deepOrange},
      {"name": "Security", "icon": Icons.security, "color": Colors.blueGrey},
      {"name": "Appliance Repair", "icon": Icons.settings_remote, "color": Colors.teal},
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.slate900, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "All Categories",
          style: GoogleFonts.publicSans(
            fontWeight: FontWeight.bold,
            color: AppColors.slate950,
          ),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 24,
          crossAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: allCategories.length,
        itemBuilder: (context, index) {
          final cat = allCategories[index];
          final color = cat["color"] as Color;
          return _buildCategoryItem(context, cat["name"] as String, cat["icon"] as IconData, color);
        },
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, String name, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        // Map simple category names to match MockDataService logic if needed
        String filterCat = name;
        if (name == "Aircon Services") filterCat = "Aircon";
        
        Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => ExploreScreen(initialCategory: filterCat),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: color.withOpacity(0.2)),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            textAlign: TextAlign.center,
            style: GoogleFonts.publicSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.slate800,
            ),
          ),
        ],
      ),
    );
  }
}
