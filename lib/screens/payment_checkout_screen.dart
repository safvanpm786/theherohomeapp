import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PaymentCheckoutScreen extends StatefulWidget {
  final double? amount;
  const PaymentCheckoutScreen({super.key, this.amount});

  @override
  State<PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<PaymentCheckoutScreen> {
  int _selectedMethod = 0; // 0 for Card, 1 for Apple Pay, 2 for Google Pay
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _cardController = TextEditingController();
  final _countryController = TextEditingController();
  bool _isProcessing = false;

  final String _stripeSecretKey = "sk_test_51TDSPXEPbjBpYBwPmV0aNQlBQRWs2rfuUifoTY5pAv7hI627b6b5PVumu3Kitfn2I6VxDdQyiGTpV1dSpj8KR87N002ULlH5t2";

  Future<void> _redirectToStripeCheckout() async {
    setState(() => _isProcessing = true);

    try {
      final amountInCents = ((widget.amount ?? 0) * 100).toInt();
      
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/checkout/sessions'),
        headers: {
          'Authorization': 'Bearer $_stripeSecretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'success_url': 'https://example.com/success',
          'cancel_url': 'https://example.com/cancel',
          'line_items[0][price_data][currency]': 'myr',
          'line_items[0][price_data][product_data][name]': 'HomeHero Professional Service',
          'line_items[0][price_data][unit_amount]': amountInCents.toString(),
          'line_items[0][quantity]': '1',
          'mode': 'payment',
        },
      );

      if (response.statusCode == 200) {
        final session = json.decode(response.body);
        final url = Uri.parse(session['url']);
        if (await canLaunchUrl(url)) {
          await launchUrl(url, mode: LaunchMode.externalApplication);
        } else {
          throw 'Could not launch $url';
        }
      } else {
        throw 'Failed to create Stripe session: ${response.body}';
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Payment Error: $e'), backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _cardController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.slate900),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Secure Checkout",
          style: GoogleFonts.publicSans(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.slate900,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.amount != null
                    ? "Pay RM ${widget.amount!.toStringAsFixed(2)}"
                    : "Payment Methods",
                style: GoogleFonts.publicSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.slate950,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "HomeHero Services • Secure Payment",
                style: GoogleFonts.publicSans(
                  fontSize: 14,
                  color: AppColors.slate500,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 40),
              _buildSectionTitle("Payment Method"),
              const SizedBox(height: 16),
              _buildPaymentMethods(),
              const SizedBox(height: 32),
              if (_selectedMethod == 0) _buildCardForm(),
              const SizedBox(height: 40),
              _buildSafetyNote(),
              const SizedBox(height: 40),
              _buildPayButton(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.publicSans(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppColors.slate950,
        textStyle: const TextStyle(letterSpacing: 0.5),
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Row(
      children: [
        _buildMethodItem(0, Icons.credit_card, "Card"),
        const SizedBox(width: 12),
        _buildMethodItem(1, Icons.apple, "Apple Pay"),
        const SizedBox(width: 12),
        _buildMethodItem(2, Icons.payment, "Bank"),
      ],
    );
  }

  Widget _buildMethodItem(int index, IconData icon, String label) {
    bool isSelected = _selectedMethod == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedMethod = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.slate200,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? AppColors.primary : AppColors.slate600),
              const SizedBox(height: 8),
              Text(
                label,
                style: GoogleFonts.publicSans(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? AppColors.primary : AppColors.slate600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardForm() {
    return Column(
      children: [
        _buildStripeField(
          "Email",
          "Email Address",
          controller: _emailController,
          validator: (value) {
            if (value == null || value.isEmpty) return 'Please enter your email';
            if (!value.contains('@')) return 'Please enter a valid email';
            return null;
          },
        ),
        const SizedBox(height: 20),
        _buildStripeField(
          "Card Information",
          "1234 5678 1234 5678",
          suffix: "MM/YY CVC",
          controller: _cardController,
          validator: (value) {
            if (value == null || value.isEmpty) return 'Please enter card details';
            if (value.replaceAll(' ', '').length < 16) return 'Invalid card number';
            return null;
          },
        ),
        const SizedBox(height: 20),
        _buildStripeField(
          "Country or region",
          "e.g. Malaysia",
          controller: _countryController,
          validator: (value) {
            if (value == null || value.isEmpty) return 'Please enter your country';
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildStripeField(
    String label,
    String hint, {
    String? suffix,
    TextEditingController? controller,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.publicSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.slate600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          cursorColor: const Color(0xFF635BFF),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.publicSans(color: AppColors.slate400, fontSize: 14),
            suffixText: suffix,
            suffixStyle: GoogleFonts.publicSans(color: AppColors.slate400, fontSize: 13),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            fillColor: Colors.white,
            filled: true,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.slate200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF635BFF), width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
            ),
          ),
          style: GoogleFonts.publicSans(color: AppColors.slate900, fontSize: 15),
        ),
      ],
    );
  }

  Widget _buildSafetyNote() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.lock_outline, size: 14, color: AppColors.slate400),
        const SizedBox(width: 6),
        Text(
          "Guaranteed safe & secure checkout",
          style: GoogleFonts.publicSans(fontSize: 12, color: AppColors.slate400),
        ),
      ],
    );
  }

  Widget _buildPayButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isProcessing
            ? null
            : () async {
                if (_selectedMethod == 0) {
                  if (_formKey.currentState?.validate() ?? false) {
                    await _redirectToStripeCheckout();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please correct the errors in the form'),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
                } else if (_selectedMethod == 1) {
                  // Apple Pay
                  _showApplePayConfirmation();
                } else {
                  // Bank or Stripe Integration for others
                  await _redirectToStripeCheckout();
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF635BFF), // Stripe Purple
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        child: _isProcessing
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              )
            : Text(
                widget.amount != null
                    ? "Pay RM ${widget.amount!.toStringAsFixed(2)}"
                    : "Save Payment Method",
                style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold),
              ),
      ),
    );
  }

  Future<void> _handlePayment() async {
    setState(() => _isProcessing = true);

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isProcessing = false);
      _showSuccess();
    }
  }

  void _showApplePayConfirmation() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 400,
        decoration: const BoxDecoration(
          color: Color(0xFF1C1C1E), // Dark iOS style
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.apple, color: Colors.white, size: 32),
                Text(
                  "Apple Pay",
                  style: GoogleFonts.publicSans(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white54),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(color: Colors.white24, height: 40),
            const Spacer(),
            const Icon(Icons.face_retouching_natural, color: Colors.white, size: 64),
            const SizedBox(height: 16),
            Text(
              "Face ID",
              style: GoogleFonts.publicSans(color: Colors.white, fontSize: 18),
            ),
            const Spacer(),
            Text(
              "Double Click to Pay",
              style: GoogleFonts.publicSans(color: Colors.white54, fontSize: 14),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _handlePayment();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Confirm with Face ID", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSuccess() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_circle_outline, color: Colors.green, size: 80),
                ),
                const SizedBox(height: 32),
                Text(
                  widget.amount != null ? "Payment Successful!" : "Details Saved!",
                  style: GoogleFonts.publicSans(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.slate900,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.amount != null
                      ? "Your booking has been confirmed."
                      : "Your payment information has been updated.",
                  style: GoogleFonts.publicSans(color: AppColors.slate500, fontSize: 16),
                ),
                const SizedBox(height: 48),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.slate900,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text("Done"),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
