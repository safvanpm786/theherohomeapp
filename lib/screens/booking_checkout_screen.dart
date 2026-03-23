import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import 'payment_checkout_screen.dart';

import '../core/models/professional.dart';

class BookingCheckoutScreen extends StatefulWidget {
  final Professional professional;
  const BookingCheckoutScreen({super.key, required this.professional});

  @override
  State<BookingCheckoutScreen> createState() => _BookingCheckoutScreenState();
}

class _BookingCheckoutScreenState extends State<BookingCheckoutScreen> {
  int selectedTimeIndex = 0;
  final List<String> timeSlots = ["09:00 AM", "11:00 AM", "01:30 PM", "04:00 PM"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Review & Book"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.help_outline)),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildServiceSummaryCard(),
                const SizedBox(height: 24),
                _buildSectionTitle("Select Date"),
                _buildCalendarMock(),
                const SizedBox(height: 24),
                _buildSectionTitle("Select Time Slot"),
                _buildTimeSlots(),
                const SizedBox(height: 24),
                _buildSectionTitle("Service Location"),
                _buildLocationCard(),
                const SizedBox(height: 24),
                _buildPaymentSummary(widget.professional.price),
                const SizedBox(height: 120), // Padding for button
              ],
            ),
          ),
          _buildConfirmButton(context),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildServiceSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate200),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: widget.professional.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: AppColors.slate100),
              errorWidget: (context, url, error) => const Icon(Icons.person, color: AppColors.slate400),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "PREMIUM SERVICE",
                  style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.professional.role,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Provided by ${widget.professional.name}",
                  style: TextStyle(fontSize: 14, color: AppColors.slate500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarMock() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate200),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_left)),
              const Text("October 2023", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_right)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ["S", "M", "T", "W", "T", "F", "S"].map((d) => Text(d, style: TextStyle(color: AppColors.slate400, fontWeight: FontWeight.bold, fontSize: 12))).toList(),
          ),
          const SizedBox(height: 12),
          // Mocking a grid for the 15th selected
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(14, (i) => _buildCalendarDay(i + 1, false)) + [_buildCalendarDay(15, true)] + List.generate(5, (i) => _buildCalendarDay(i + 16, false)),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarDay(int day, bool isSelected) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.transparent,
        shape: BoxShape.circle,
        boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : null,
      ),
      child: Center(
        child: Text(
          day.toString(),
          style: TextStyle(
            color: isSelected ? Colors.white : (day < 5 ? AppColors.slate300 : AppColors.slate900),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSlots() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: timeSlots.asMap().entries.map((entry) {
        final isSelected = selectedTimeIndex == entry.key;
        return GestureDetector(
          onTap: () => setState(() => selectedTimeIndex = entry.key),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isSelected ? AppColors.primary : AppColors.slate200),
              boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))] : null,
            ),
            child: Text(
              entry.value,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.slate700,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLocationCard() {
    return Container(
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
            child: const Icon(Icons.location_on, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("123 Maple Street, Apt 4B", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text("San Francisco, CA 94105", style: TextStyle(fontSize: 12, color: AppColors.slate500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary(String price) {
    // Extract numeric price if possible, or use a default
    // price format is "RM 30/hr"
    final numericPrice = double.tryParse(price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
    const serviceFee = 12.50;
    const tax = 8.40;
    final total = numericPrice + serviceFee + tax;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.slate900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Payment Summary",
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildSummaryRow("Base Rate", price),
          _buildSummaryRow("Service Fee", "RM ${serviceFee.toStringAsFixed(2)}"),
          _buildSummaryRow("Tax", "RM ${tax.toStringAsFixed(2)}"),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: AppColors.slate700),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Total Amount", style: TextStyle(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.bold)),
              Text("RM ${total.toStringAsFixed(2)}", style: const TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.slate400, fontSize: 14)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          border: const Border(top: BorderSide(color: AppColors.slate200)),
        ),
        child: ElevatedButton(
          onPressed: () {
            final numericPrice = double.tryParse(widget.professional.price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
            final total = numericPrice + 12.50 + 8.40;
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PaymentCheckoutScreen(amount: total),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 8,
            shadowColor: AppColors.primary.withOpacity(0.4),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Confirm Booking", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              SizedBox(width: 8),
              Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
