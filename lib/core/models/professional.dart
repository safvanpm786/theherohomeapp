class Professional {
  final String id;
  final String name;
  final String role;
  final double rating;
  final String price;
  final String category;
  final String imageUrl;
  final String experience;
  final String description;

  Professional({
    required this.id,
    required this.name,
    required this.role,
    required this.rating,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.experience = "5+ years",
    this.description = "Expert professional with extensive experience in the field.",
  });
}
