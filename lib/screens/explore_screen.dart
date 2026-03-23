import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/services/mock_data_service.dart';
import '../core/models/professional.dart';
import 'provider_profile_screen.dart';

class ExploreScreen extends StatefulWidget {
  final String? initialQuery;
  final String? initialCategory;

  const ExploreScreen({super.key, this.initialQuery, this.initialCategory});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final MockDataService _dataService = MockDataService();
  late TextEditingController _searchController;
  String _selectedCategory = "All";
  List<Professional> _results = [];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
    _selectedCategory = widget.initialCategory ?? "All";
    _updateResults();
  }

  void _updateResults() {
    setState(() {
      _results = _dataService.getProfessionals(
        query: _searchController.text.isEmpty ? null : _searchController.text,
        category: _selectedCategory,
      );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: _buildHeader(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildSearchBar(),
            ),
            const SizedBox(height: 24),
            _buildCategoryFilter(),
            const SizedBox(height: 16),
            Expanded(
              child: _results.isEmpty 
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: _results.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildProfessionalCard(_results[index]),
                    ),
                  ),
            ),
            const SizedBox(height: 100), // Padding for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Explore Services",
          style: GoogleFonts.publicSans(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.slate950,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Find the best experts in your area",
          style: GoogleFonts.publicSans(
            fontSize: 16,
            color: AppColors.slate500,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => _updateResults(),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "Search for 'Deep Cleaning'...",
          hintStyle: GoogleFonts.publicSans(
            color: AppColors.slate400,
            fontWeight: FontWeight.w500,
          ),
          icon: const Icon(Icons.search, color: AppColors.primary),
          suffixIcon: _searchController.text.isNotEmpty 
            ? IconButton(
                icon: const Icon(Icons.close, color: AppColors.slate400),
                onPressed: () {
                  _searchController.clear();
                  _updateResults();
                },
              )
            : const Icon(Icons.tune, color: AppColors.slate400),
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final categories = ["All", "Electrician", "Plumber", "Cleaner", "Painter", "Security", "Handyman"];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = _selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(cat),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    _selectedCategory = cat;
                    _updateResults();
                  });
                }
              },
              selectedColor: AppColors.primary,
              labelStyle: GoogleFonts.publicSans(
                color: isSelected ? Colors.white : AppColors.slate600,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              backgroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: isSelected ? AppColors.primary : AppColors.slate200),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfessionalCard(Professional pro) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => ProviderProfileScreen(professional: pro)));
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.slate200),
        ),
        child: Row(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.slate100,
                image: DecorationImage(
                  image: NetworkImage(pro.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        pro.name,
                        style: GoogleFonts.publicSans(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.slate900,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFFEF9C3), borderRadius: BorderRadius.circular(4)),
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Color(0xFFA16207), size: 12),
                            const SizedBox(width: 2),
                            Text(pro.rating.toString(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFFA16207))),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Text(
                    pro.role,
                    style: GoogleFonts.publicSans(
                      fontSize: 13,
                      color: AppColors.slate500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Starts at ${pro.price}",
                        style: GoogleFonts.publicSans(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: AppColors.slate300),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_outlined, size: 64, color: AppColors.slate300),
          const SizedBox(height: 16),
          Text(
            "No professionals found",
            style: GoogleFonts.publicSans(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.slate900,
            ),
          ),
          Text(
            "Try a different search or category",
            style: GoogleFonts.publicSans(
              fontSize: 14,
              color: AppColors.slate500,
            ),
          ),
        ],
      ),
    );
  }
}
