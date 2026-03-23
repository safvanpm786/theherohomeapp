import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chat_detail_screen.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Messages",
          style: GoogleFonts.publicSans(
            fontWeight: FontWeight.bold,
            color: AppColors.slate950,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.slate600),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.slate600),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.slate100, height: 1),
        ),
      ),
      body: ListView(
        children: [
          _buildChatItem(
            "Marcus Thorne",
            "Expert Plumber",
            "I'll be there by 10 AM tomorrow. Does that work?",
            "2 min ago",
            "https://lh3.googleusercontent.com/aida-public/AB6AXuC8sCQM7sFOG4S2YI_pUmHzjDOw03JT-Ihg-fkQtsStDdit4-GaoxZZ4X1aSQ8oo7_nRfZ48GLPhRp5-ZTkrt3WuaZdVc947DkRQZNFq07NJBeaBySvjBGoQayfpEt0fz2ktGK8Otx7kpGmPiXpd6pfhAX51PVDvjU3GC6lpfml4BBac31WGtVHAlMTnbO2jTn5e7wvbWkQZYo91xzxE0jfqoZGU6ic0pvtNNgNSJLrkBU3trPAElsnwQeaWTZroE_Q68SiDBsEjQ",
            context,
            unreadCount: 2,
            isOnline: true,
          ),
          _buildChatItem(
            "Elena Rodriguez",
            "Top Rated Cleaner",
            "Thank you for the booking! My team will bring all materials.",
            "1 hour ago",
            "https://lh3.googleusercontent.com/aida-public/AB6AXuAIp9PO6aQCXPtcF7Zsq6HqPU6Yw1aNWCwa1UIhRlXcYXanlhgK0RVAPWS6vDj-Ir2dfGs394Dm6pTmdUMdr3qR6SFRC0MPnmUPnle-IVQlgV2K8TCJpeN0dXvlqfLXJ2pJwbOcPxXdsDB0BFgD7qrvoLtHFdiYbW1B0MJJOQci15mY7Gngqms3gUxD-LOoyPtRYRmxxOHOQWF2JnYA9YHx0KL6gpE_JDBjwezOTg1rGVWOhLi_cblG9F-G3OJEruXD-YJWcrYBjQ",
            context,
            isOnline: false,
          ),
          _buildChatItem(
            "Support Center",
            "HomeHero Support",
            "Your ticket #4421 has been resolved. Let us know if you need help.",
            "Yesterday",
            "", // No image
            context,
            isOnline: true,
          ),
        ],
      ),
    );
  }

  Widget _buildChatItem(
    String name,
    String role,
    String lastMessage,
    String time,
    String imageUrl,
    BuildContext context, {
    int unreadCount = 0,
    bool isOnline = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.slate50)),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ChatDetailScreen(
                  name: name,
                  imageUrl: imageUrl.isNotEmpty
                      ? imageUrl
                      : "https://ui-avatars.com/api/?name=$name&background=random",
                ),
            ),
          );
        },
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.slate100,
                  backgroundImage: imageUrl.isNotEmpty ? NetworkImage(imageUrl) : null,
                  child: imageUrl.isEmpty ? const Icon(Icons.person, color: AppColors.slate400) : null,
                ),
                if (isOnline)
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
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
                        name,
                        style: GoogleFonts.publicSans(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.slate950,
                        ),
                      ),
                      Text(
                        time,
                        style: GoogleFonts.publicSans(
                          fontSize: 12,
                          color: AppColors.slate400,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    role,
                    style: GoogleFonts.publicSans(
                      fontSize: 13,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.publicSans(
                            fontSize: 14,
                            color: unreadCount > 0 ? AppColors.slate900 : AppColors.slate500,
                            fontWeight: unreadCount > 0 ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ),
                      if (unreadCount > 0)
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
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
}
