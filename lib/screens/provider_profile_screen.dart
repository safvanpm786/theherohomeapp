import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'booking_checkout_screen.dart';

import '../core/models/professional.dart';

class ProviderProfileScreen extends StatelessWidget {
  final Professional professional;
  const ProviderProfileScreen({super.key, required this.professional});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.slate900),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Provider Profile",
          style: TextStyle(color: AppColors.slate900, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: AppColors.slate900),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.slate200, height: 1),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileHeader(),
                _buildStatsRow(),
                _buildAboutSection(),
                _buildServicesOffered(),
                _buildReviewsSection(),
              ],
            ),
          ),
          _buildStickyBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      width: double.infinity,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
                  ],
                  image: DecorationImage(
                    image: NetworkImage(professional.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.verified, color: Colors.white, size: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            professional.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.slate900),
          ),
          Text(
            professional.role,
            style: const TextStyle(fontSize: 16, color: AppColors.slate600, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified, color: AppColors.primary, size: 16),
              const SizedBox(width: 4),
              Text(
                "VERIFIED PROVIDER",
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          _buildStatCard(professional.rating.toString(), "Rating", Icons.star, AppColors.yellow500),
          const SizedBox(width: 12),
          _buildStatCard("124", "Jobs Done", null, null),
          const SizedBox(width: 12),
          _buildStatCard(professional.experience, "Experience", null, null),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData? icon, Color? iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.slate200),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: iconColor),
                  const SizedBox(width: 4),
                ],
                Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 10, color: AppColors.slate500, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return const Padding(
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("About", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text(
            "Professional home service provider with over 5 years of experience in electrical and plumbing repairs. Committed to high-quality workmanship, transparent pricing, and absolute customer satisfaction. I specialize in complex home troubleshooting and emergency repairs.",
            style: TextStyle(fontSize: 15, color: AppColors.slate600, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesOffered() {
    final services = [
      {"name": "General Electrical", "price": "RM 65.00", "unit": "per hour", "icon": Icons.electrical_services},
      {"name": "Leaking Pipe Repair", "price": "RM 80.00", "unit": "flat rate", "icon": Icons.plumbing},
      {"name": "Furniture Assembly", "price": "RM 45.00", "unit": "per item", "icon": Icons.build},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Services Offered", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(onPressed: () {}, child: const Text("View All", style: TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 8),
          ...services.map((s) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.slate200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: Icon(s["icon"] as IconData, color: AppColors.primary),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s["name"] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                          const Text("Starting from", style: TextStyle(fontSize: 12, color: AppColors.slate500, fontStyle: FontStyle.italic)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(s["price"] as String, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(s["unit"] as String, style: const TextStyle(fontSize: 10, color: AppColors.slate400)),
                      ],
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildReviewsSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Recent Reviews", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(onPressed: () {}, child: const Text("See More", style: TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
          _buildReviewCard("Sarah Jenkins", "2 days ago", "Alex was incredibly professional and fixed my kitchen sink in under an hour. Highly recommended!", 5),
          const SizedBox(height: 12),
          _buildReviewCard("Mike Ross", "1 week ago", "Great service for electrical wiring. Arrived on time and cleaned up afterwards.", 4),
        ],
      ),
    );
  }

  Widget _buildReviewCard(String name, String date, String text, int rating) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 16, backgroundColor: AppColors.slate200),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      Text(date, style: const TextStyle(fontSize: 10, color: AppColors.slate400)),
                    ],
                  ),
                ],
              ),
              Row(children: List.generate(5, (index) => Icon(Icons.star, size: 14, color: index < rating ? AppColors.yellow500 : AppColors.slate200))),
            ],
          ),
          const SizedBox(height: 8),
          Text("\"$text\"", style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: AppColors.slate600)),
        ],
      ),
    );
  }

  Widget _buildStickyBottomBar(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), offset: const Offset(0, -4), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("AVG. RATE", style: TextStyle(fontSize: 10, color: AppColors.slate500, fontWeight: FontWeight.bold)),
                Text.rich(TextSpan(children: [
                  TextSpan(text: professional.price.split('/')[0], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.slate900)),
                  TextSpan(text: "/${professional.price.split('/').length > 1 ? professional.price.split('/')[1] : 'hr'}", style: const TextStyle(fontSize: 14, color: AppColors.slate500)),
                ])),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => BookingCheckoutScreen(professional: professional)));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  shadowColor: AppColors.primary.withOpacity(0.4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Book Now", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(width: 8),
                    Icon(Icons.calendar_today, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
