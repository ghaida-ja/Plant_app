import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/core/resources/colors.dart';
import 'package:final_project/favirut.dart';
import 'package:final_project/views/create_post/create_posts.dart';
import 'package:final_project/views/auth/login/login_page.dart';
import 'package:final_project/views/home/widgets/post_card.dart';
import 'package:final_project/views/post_details/post_details.dart';
import 'package:final_project/core/storage/shared_prefs_helper.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..fetchPosts(),
      child: HomePage(),
    );
  }
}

// ---------------- UI Page ----------------

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final PageController _pageController = PageController(viewportFraction: 0.75);
  int _currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.background,
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (_, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeSuccess) {
            final posts = state.posts;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  floating: true,
                  expandedHeight: 180,
                  backgroundColor: ColorsManager.background,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: ColorsManager.mainGradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(40),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -50,
                            top: -20,
                            child: Icon(
                              Icons.eco_rounded,
                              size: 200,
                              color: ColorsManager.white.withOpacity(0.1),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 70, 24, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Discover",
                                  style: GoogleFonts.outfit(
                                    color: ColorsManager.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -1,
                                  ),
                                ),
                                Text(
                                  "Amazing Plants & Stories",
                                  style: GoogleFonts.outfit(
                                    color: ColorsManager.white.withOpacity(0.8),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    Container(
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: ColorsManager.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.favorite_rounded,
                          color: ColorsManager.white,
                        ),
                        onPressed: () {
                          final cubit = context.read<HomeCubit>();
                          final favoritePosts = (state as HomeSuccess).posts
                              .where((p) => cubit.favorites.contains(p['id']))
                              .toList();

                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => FavoritesPage(
                                favoritePosts: favoritePosts,
                                onRemove: (post) {
                                  cubit.removeFavorite(post['id']);
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(
                        color: ColorsManager.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.logout_rounded,
                          color: ColorsManager.white,
                        ),
                        onPressed: () {
                          SharedPrefsHelper().clear();
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (_) => LoginView()),
                            (_) => false,
                          );
                        },
                      ),
                    ),
                  ],
                ),
                if (posts.isEmpty)
                  const SliverFillRemaining(
                    child: Center(
                      child: Text(
                        "No posts found",
                        style: TextStyle(
                          color: ColorsManager.textPrimary,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  )
                else
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(28, 32, 28, 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Featured Posts",
                                    style: GoogleFonts.outfit(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800,
                                      color: ColorsManager.textPrimary,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    height: 4,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      color: ColorsManager.secondary,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "See All",
                                  style: GoogleFonts.outfit(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: ColorsManager.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 520, // ارتفاع الكارد
                          child: Stack(
                            children: [
                              PageView.builder(
                                controller: _pageController,
                                itemCount: posts.length,
                                onPageChanged: (index) => _currentPage = index,
                                itemBuilder: (context, index) {
                                  final post = posts[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    child: PostCard(
                                      post: post,
                                      isFavorite: context
                                          .read<HomeCubit>()
                                          .favorites
                                          .contains(post['id']),
                                      onTap: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) => PostDetails(post),
                                          ),
                                        );
                                      },
                                      onFavorite: () {
                                        context
                                            .read<HomeCubit>()
                                            .toggleFavorite(post['id']);
                                      },
                                      onDelete: () async {
                                        await FirebaseFirestore.instance
                                            .collection('posts')
                                            .doc(post['id'])
                                            .delete();
                                        context.read<HomeCubit>().fetchPosts();
                                      },
                                    ),
                                  );
                                },
                              ),
                              // أزرار التنقل
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                child: IconButton(
                                  icon: Icon(
                                    Icons.arrow_back_ios,
                                    color: ColorsManager.primary,
                                  ),
                                  onPressed: () {
                                    if (_currentPage > 0) {
                                      _currentPage--;
                                      _pageController.animateToPage(
                                        _currentPage,
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.easeInOut,
                                      );
                                    }
                                  },
                                ),
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                bottom: 0,
                                child: IconButton(
                                  icon: Icon(
                                    Icons.arrow_forward_ios,
                                    color: ColorsManager.primary,
                                  ),
                                  onPressed: () {
                                    if (_currentPage < posts.length - 1) {
                                      _currentPage++;
                                      _pageController.animateToPage(
                                        _currentPage,
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.easeInOut,
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Add another section or more content to make it look full
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: ColorsManager.softGradient,
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Share your plants!",
                                        style: GoogleFonts.outfit(
                                          color: ColorsManager.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "Join our green community today.",
                                        style: GoogleFonts.outfit(
                                          color: ColorsManager.white
                                              .withOpacity(0.9),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.add_circle_rounded,
                                  color: ColorsManager.white,
                                  size: 40,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
              ],
            );
          } else if (state is HomeFailure) {
            return Center(child: Text(state.errorMessage));
          }

          return const SizedBox();
        },
      ),
      floatingActionButton: Container(
        height: 70,
        width: 70,
        child: FloatingActionButton(
          onPressed: () {
            final cubit = context.read<HomeCubit>();
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const CreatePostView()))
                .then((_) => cubit.fetchPosts());
          },
          child: const Icon(Icons.add_rounded, size: 36),
          elevation: 10,
        ),
      ),
    );
  }
}

// ---------------- Cubit ----------------

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  List<String> favorites = []; // IDs للمفضلة

  Future<void> fetchPosts() async {
    emit(HomeLoading());
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('posts')
          .orderBy('timestamp')
          .get();

      final posts = snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id; // حفظ ID لكل بوست
        return data;
      }).toList();

      emit(HomeSuccess(posts));
    } catch (e) {
      //emit(HomeFailure("Failed to load posts"));
      print(
        "Firestore Error: $e",
      ); // هذا السطر سيخبرك بالسبب الحقيقي في الـ Debug Console
      emit(HomeFailure(e.toString()));
    }
  }

  void toggleFavorite(String postId) {
    if (favorites.contains(postId)) {
      favorites.remove(postId);
    } else {
      favorites.add(postId);
    }
    emit(HomeSuccess((state as HomeSuccess).posts)); // إعادة بناء الواجهة
  }

  void removeFavorite(String postId) {
    favorites.remove(postId);
    emit(HomeSuccess((state as HomeSuccess).posts));
  }
}
// ---------------- States ----------------

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<Map<String, dynamic>> posts;
  HomeSuccess(this.posts);
}

class HomeFailure extends HomeState {
  final String errorMessage;
  HomeFailure(this.errorMessage);
}
