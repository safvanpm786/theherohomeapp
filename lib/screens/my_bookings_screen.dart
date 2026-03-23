import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {}, // Handled by bottom nav in MainScreen usually
          ),
          title: const Text("My Bookings"),
          bottom: TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.slate500,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            tabs: [
              Tab(text: "Upcoming"),
              Tab(text: "Past"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildBookingsList(context, true),
            _buildBookingsList(context, false),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingsList(BuildContext context, bool isUpcoming) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBookingCard(
            context,
            status: "Confirmed",
            statusColor: Colors.green,
            id: "#HH-8291",
            title: "Deep House Cleaning",
            provider: "Sarah Johnson",
            date: "Oct 24, 2023",
            time: "09:00 AM - 12:00 PM",
            img: "https://lh3.googleusercontent.com/aida-public/AB6AXuASEkQwgBw1w2EdiTii92Tnh09BpOmOr8pLPN8vD4B8lYi9udTqTragN1EzmW5oEsrI7-6vmrB-g2c7o7Hz1r8x6slCV6a2_j6qN6YeYUyvVp9b_J33KEbyxJ9Q-M9VqRtztTMuYO0ymeuI7hwDVGNmD92mV1RwmRC6OLv8IFcU6aMUSiT1s_p0n85YfchxsTmDXma84ml98_4gFej79-k72TGEbJaK4qgL7XaC7r-NQAsGrtMbjLLK9HtpEYSUoI6LfMYH6FpX5g",
            actionLabel: "Manage",
          ),
          const SizedBox(height: 16),
          _buildBookingCard(
            context,
            status: "In Progress",
            statusColor: AppColors.primary,
            id: "#HH-7432",
            title: "Plumbing Repair",
            provider: "Mike's Pro Services",
            date: "Today",
            time: "02:00 PM",
            img: "https://lh3.googleusercontent.com/aida-public/AB6AXuDcWWRXzA4F3HBWnjwCX30QJyOtJX42N4gsgDcQmeqY7whDOvdcuH2Vj7R73sdhFOLL8f-afRoqf7et8K_YqD3Hl83Umjs7xz1BM7I-ifoP6DTkqDDLzFJT0iLlA_Pk59ia5is082yEZ3P6BkX8-wlknyzIpOIYWiXUY0YwQzlHUbJwcHdXSppC8HL4OVu2mQb7RkQAKE5UbswkpweQkD9ma-6zHNJEEA6NmB5ln0-RF0VlMnvOPah0yLtaUhILemJbLQYv5UVUTQ",
            actionLabel: "Track",
          ),
          const SizedBox(height: 24),
          const Text(
            "SUGGESTIONS FOR YOU",
            style: TextStyle(color: AppColors.slate400, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.5),
          ),
          const SizedBox(height: 16),
          _buildSuggestionPromo(),
          const SizedBox(height: 100), // Space for bottom nav
        ],
      ),
    );
  }

  Widget _buildBookingCard(
    BuildContext context, {
    required String status,
    required Color statusColor,
    required String id,
    required String title,
    required String provider,
    required String date,
    required String time,
    required String img,
    required String actionLabel,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(id, style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.slate950)),
                  Text("Provider: $provider", style: const TextStyle(fontSize: 14, color: AppColors.slate500)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 14, color: AppColors.slate400),
                      const SizedBox(width: 6),
                      Text(date, style: const TextStyle(fontSize: 12, color: AppColors.slate600, fontWeight: FontWeight.w500)),
                      const SizedBox(width: 16),
                      const Icon(Icons.schedule, size: 14, color: AppColors.slate400),
                      const SizedBox(width: 6),
                      Text(time, style: const TextStyle(fontSize: 12, color: AppColors.slate600, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(actionLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.slate700,
                            side: const BorderSide(color: AppColors.slate200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text("Details", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Image.network(
            img,
            width: 120,
            height: 200,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionPromo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Lawn Maintenance",
                  style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Keep your garden pristine this weekend with 20% off.",
                  style: TextStyle(color: AppColors.slate600, fontSize: 12),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                  child: Row(
                    children: [
                      Text("Book Now", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                      Icon(Icons.chevron_right, size: 16, color: AppColors.primary),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.2), shape: BoxShape.circle),
            child: const Icon(Icons.eco, color: AppColors.primary, size: 32),
          ),
        ],
      ),
    );
  }
}
