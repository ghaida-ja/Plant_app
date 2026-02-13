import 'package:final_project/core/resources/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoritesPage extends StatelessWidget {
  final List<Map<String, dynamic>> favoritePosts;
  final Function(Map<String, dynamic>) onRemove;

  const FavoritesPage({
    super.key,
    required this.favoritePosts,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: ColorsManager.background,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: ColorsManager.textPrimary,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              "Your Favorites",
              style: GoogleFonts.outfit(
                color: ColorsManager.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (favoritePosts.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border_rounded,
                      size: 80,
                      color: ColorsManager.primary.withOpacity(0.1),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "No favorites yet",
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        color: ColorsManager.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Explore and save your favorite plants!",
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: ColorsManager.textHint,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final post = favoritePosts[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: ColorsManager.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: ColorsManager.primary.withOpacity(0.04),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ListTile(
                      onTap: () {
                        // Optional: Navigate to details from favorite
                      },
                      contentPadding: const EdgeInsets.all(12),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          width: 60,
                          height: 60,
                          color: ColorsManager.primary.withOpacity(0.05),
                          child:
                              post['imageUrl'] != null &&
                                  post['imageUrl'].toString().isNotEmpty
                              ? Image.network(
                                  post['imageUrl'],
                                  fit: BoxFit.cover,
                                )
                              : const Icon(
                                  Icons.image,
                                  color: ColorsManager.textHint,
                                ),
                        ),
                      ),
                      title: Text(
                        post['title'] ?? 'Untitled',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: ColorsManager.textPrimary,
                        ),
                      ),
                      subtitle: Text(
                        post['author'] ?? 'Unknown Author',
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: ColorsManager.textSecondary,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.favorite_rounded,
                          color: ColorsManager.error,
                        ),
                        onPressed: () => onRemove(post),
                      ),
                    ),
                  );
                }, childCount: favoritePosts.length),
              ),
            ),
        ],
      ),
    );
  }
}
