import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'settings_placeholder_screen.dart';
import 'payment_checkout_screen.dart';
import 'promotions_screen.dart';

class ProfileUserScreen extends StatelessWidget {
  const ProfileUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context),
            _buildActionList(context),
            const SizedBox(height: 100), // Padding for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 80, bottom: 40, left: 24, right: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary.withOpacity(0.1), width: 4),
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuCrsGVSB7lTH-CZA7nx1V5uc2TrZG6IS7kPwCT6Tyd2o7PbsjoWWnvcweLiRuTfzAQd81MRgg02KMhL2XlxN2M675lBxF3x8LfAVLZDa9MOJrNupvtG5RB2QAB-ryP4YKBz0uGf1K0dJE26-VVhBWPrdkNvN-omPopG0Rx58twY5rWr7Gyf_HfnbMTXVm2lvYAN3wWm-rgWzZXMPXq6OLNl2IJ-Uz_Nw4OEn0JnT1dWbjJYzvYMyYL8M9xFb7E414evDdIaCnZklw"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            "Alex Rivera",
            style: GoogleFonts.publicSans(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.slate950,
            ),
          ),
          Text(
            "alex.rivera@example.com",
            style: GoogleFonts.publicSans(
              fontSize: 14,
              color: AppColors.slate500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStat("12", "Bookings"),
              Container(width: 1, height: 24, color: AppColors.slate200, margin: const EdgeInsets.symmetric(horizontal: 24)),
              _buildStat("RM 450", "Saved"),
              Container(width: 1, height: 24, color: AppColors.slate200, margin: const EdgeInsets.symmetric(horizontal: 24)),
              _buildStat("4.8", "Score"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.publicSans(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.slate900,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.publicSans(
            fontSize: 12,
            color: AppColors.slate500,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildActionList(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          _buildActionItem("Payment Methods", Icons.payment_outlined, Colors.purple, context),
          _buildActionItem("Promotions & Offers", Icons.local_offer_outlined, Colors.orange, context),
          _buildActionItem("Saved Addresses", Icons.location_on_outlined, Colors.blue, context),
          _buildActionItem("Help Center", Icons.help_outline, Colors.green, context),
          _buildActionItem("Privacy Settings", Icons.security_outlined, Colors.red, context),
          const SizedBox(height: 32),
          TextButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
            child: Text(
              "Sign Out",
              style: GoogleFonts.publicSans(
                color: Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem(String title, IconData icon, Color color, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate200),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        title: Text(
          title,
          style: GoogleFonts.publicSans(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: AppColors.slate900,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppColors.slate300),
        onTap: () {
          if (title == "Payment Methods") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PaymentCheckoutScreen(),
              ),
            );
          } else if (title == "Promotions & Offers") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PromotionsScreen(),
              ),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SettingsPlaceholderScreen(title: title),
              ),
            );
          }
        },
      ),
    );
  }
}
