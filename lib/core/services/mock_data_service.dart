import '../models/professional.dart';

class MockDataService {
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  final List<Professional> _professionals = [
    Professional(
      id: "1",
      name: "Marcus Thorne",
      role: "Expert Plumber",
      rating: 4.9,
      price: "RM 45/hr",
      category: "Plumber",
      experience: "8+ years exp.",
      imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuC8sCQM7sFOG4S2YI_pUmHzjDOw03JT-Ihg-fkQtsStDdit4-GaoxZZ4X1aSQ8oo7_nRfZ48GLPhRp5-ZTkrt3WuaZdVc947DkRQZNFq07NJBeaBySvjBGoQayfpEt0fz2ktGK8Otx7kpGmPiXpd6pfhAX51PVDvjU3GC6lpfml4BBac31WGtVHAlMTnbO2jTn5e7wvbWkQZYo91xzxE0jfqoZGU6ic0pvtNNgNSJLrkBU3trPAElsnwQeaWTZroE_Q68SiDBsEjQ",
    ),
    Professional(
      id: "2",
      name: "Elena Rodriguez",
      role: "Deep Cleaning Expert",
      rating: 4.8,
      price: "RM 30/hr",
      category: "Cleaner",
      experience: "5+ years exp.",
      imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuAIp9PO6aQCXPtcF7Zsq6HqPU6Yw1aNWCwa1UIhRlXcYXanlhgK0RVAPWS6vDj-Ir2dfGs394Dm6pTmdUMdr3qR6SFRC0MPnmUPnle-IVQlgV2K8TCJpeN0dXvlqfLXJ2pJwbOcPxXdsDB0BFgD7qrvoLtHFdiYbW1B0MJJOQci15mY7Gngqms3gUxD-LOoyPtRYRmxxOHOQWF2JnYA9YHx0KL6gpE_JDBjwezOTg1rGVWOhLi_cblG9F-G3OJEruXD-YJWcrYBjQ",
    ),
    Professional(
      id: "3",
      name: "Jonathan Smith",
      role: "Master Electrician",
      rating: 4.9,
      price: "RM 50/hr",
      category: "Electrician",
      experience: "10+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1560250097-0b93528c311a?q=80&w=200&h=200&fit=crop",
    ),
    Professional(
      id: "4",
      name: "Sarah Connor",
      role: "Home Security Expert",
      rating: 4.8,
      price: "RM 55/hr",
      category: "Security",
      experience: "7+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=200&h=200&fit=crop",
    ),
    Professional(
      id: "5",
      name: "David Chen",
      role: "Interior Painter",
      rating: 4.7,
      price: "RM 35/hr",
      category: "Painter",
      experience: "6+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1540569014015-19a7be504e3a?q=80&w=200&h=200&fit=crop",
    ),
    Professional(
      id: "6",
      name: "Siti Ahmad",
      role: "Aircon Technician",
      rating: 4.9,
      price: "RM 60/hr",
      category: "Aircon",
      experience: "12+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1581092921461-eab62e92c859?q=80&w=200&h=200&fit=crop",
    ),
    Professional(
      id: "7",
      name: "Michael Wong",
      role: "Professional Handyman",
      rating: 4.6,
      price: "RM 40/hr",
      category: "Handyman",
      experience: "4+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1595844730298-b9f1ff9b5993?q=80&w=200&h=200&fit=crop",
    ),
    Professional(
      id: "8",
      name: "Lisa Tan",
      role: "Garden Landscape Designer",
      rating: 4.8,
      price: "RM 45/hr",
      category: "Gardening",
      experience: "7+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1585913652317-062e76d9006c?q=80&w=200&h=200&fit=crop",
    ),
    Professional(
      id: "9",
      name: "Raju Krishnan",
      role: "Emergency Plumber",
      rating: 4.5,
      price: "RM 55/hr",
      category: "Plumber",
      experience: "15+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=200&h=200&fit=crop",
    ),
    Professional(
      id: "10",
      name: "Aisha Bakar",
      role: "Deep Clean Specialist",
      rating: 4.9,
      price: "RM 35/hr",
      category: "Cleaner",
      experience: "3+ years exp.",
      imageUrl: "https://images.unsplash.com/photo-1581578731518-ea63f4581171?q=80&w=200&h=200&fit=crop",
    ),
  ];

  List<Professional> getProfessionals({String? query, String? category}) {
    return _professionals.where((pro) {
      final matchesQuery = query == null || 
          pro.name.toLowerCase().contains(query.toLowerCase()) || 
          pro.role.toLowerCase().contains(query.toLowerCase());
      final matchesCategory = category == null || 
          category == "All" ||
          pro.category.toLowerCase() == category.toLowerCase();
      return matchesQuery && matchesCategory;
    }).toList();
  }

  List<Professional> getFeatured() {
    return _professionals.take(5).toList();
  }
}
