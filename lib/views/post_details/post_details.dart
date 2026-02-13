import 'package:final_project/core/resources/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PostDetails extends StatelessWidget {
  final Map<String, dynamic> data;

  const PostDetails(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.background,
      body: CustomScrollView(
        slivers: [
          // Visual Header
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            stretch: true,
            backgroundColor: ColorsManager.primary,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: ColorsManager.white.withOpacity(0.4),
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: ColorsManager.white,
                    size: 18,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Hero(
                tag: 'post_image_${data['id']}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    data['imageUrl'] != null &&
                            data['imageUrl'].toString().isNotEmpty
                        ? Image.network(data['imageUrl'], fit: BoxFit.cover)
                        : Container(
                            color: ColorsManager.primary.withOpacity(0.1),
                            child: const Icon(
                              Icons.image_not_supported,
                              color: ColorsManager.primary,
                              size: 80,
                            ),
                          ),
                    // Gradient Overlay
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black26,
                            Colors.black54,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Container(
              transform: Matrix4.translationValues(0, -30, 0),
              decoration: const BoxDecoration(
                color: ColorsManager.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: ColorsManager.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Nature",
                            style: GoogleFonts.outfit(
                              color: ColorsManager.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.share_outlined,
                          color: ColorsManager.textSecondary,
                          size: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      data['title'] ?? "Untitled",
                      style: GoogleFonts.outfit(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                        color: ColorsManager.textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 12,
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150?u=plant_user',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          data['author'] ?? "Green Enthuisiast",
                          style: GoogleFonts.outfit(
                            color: ColorsManager.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.remove_red_eye_outlined,
                          size: 16,
                          color: ColorsManager.textHint,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${data['views'] ?? 0}',
                          style: GoogleFonts.outfit(
                            color: ColorsManager.textHint,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Divider(color: Color(0xFFE0E0E0)),
                    ),
                    Text(
                      "About this post",
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: ColorsManager.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      data['content'] ?? '',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        height: 1.6,
                        color: ColorsManager.textPrimary.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
