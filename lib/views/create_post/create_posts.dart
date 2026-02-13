import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:final_project/core/resources/colors.dart';
import 'package:final_project/utilities/pick_images.dart';
import 'package:final_project/core/storage/shared_prefs_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:google_fonts/google_fonts.dart';

// ---------------- View Wrapper ----------------
class CreatePostView extends StatelessWidget {
  const CreatePostView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CreatePostCubit(),
      child: const CreatePostPage(),
    );
  }
}

// ---------------- Page UI ----------------
class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  String? uploadedImageUrl;
  Uint8List? _imageData;

  Future<void> _pickAndUploadImage() async {
    final pickedImage = await pickImage();

    if (pickedImage != null) {
      try {
        final bytes = await pickedImage.readAsBytes();
        final fileName = pickedImage.name;

        setState(() {
          _imageData = bytes;
        });

        if (!mounted) return;
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: ColorsManager.surface,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const CircularProgressIndicator(strokeWidth: 3),
            ),
          ),
        );
        final imagePath = await uploadImageFromBytes(bytes, fileName);
        setState(() {
          uploadedImageUrl = imagePath;
        });
        if (!mounted) return;
        Navigator.of(context).pop();
      } catch (e) {
        if (!mounted) return;
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to upload image. Please try again."),
            backgroundColor: ColorsManager.error,
          ),
        );
      }
    }
  }

  void _submitPost() {
    context.read<CreatePostCubit>().submitPost(
      titleController.text.trim(),
      contentController.text.trim(),
      uploadedImageUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.background,
      appBar: AppBar(
        backgroundColor: ColorsManager.background,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Write Story",
          style: GoogleFonts.outfit(
            color: ColorsManager.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.close_rounded,
            color: ColorsManager.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocConsumer<CreatePostCubit, CreatePostState>(
        listener: (_, state) {
          if (state is CreatePostLoading) {
            // Already handled by upload dialog for image, but for text only:
            // Could show a general loading overlay
          } else {
            if (state is CreatePostSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Your post is now live!"),
                  backgroundColor: ColorsManager.success,
                ),
              );
              Navigator.of(context).pop();
            } else if (state is CreatePostFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage),
                  backgroundColor: ColorsManager.error,
                ),
              );
            }
          }
        },
        builder: (_, state) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    "What's on your mind?",
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: ColorsManager.textPrimary,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    controller: titleController,
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                    decoration: InputDecoration(
                      hintText: "Enter a catchy title...",
                      prefixIcon: const Icon(Icons.title_rounded, size: 22),
                      fillColor: ColorsManager.surface,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: contentController,
                    maxLines: 8,
                    style: GoogleFonts.outfit(fontSize: 16),
                    decoration: InputDecoration(
                      hintText: "Tell your story here...",
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(bottom: 140),
                        child: Icon(Icons.notes_rounded, size: 22),
                      ),
                      fillColor: ColorsManager.surface,
                    ),
                  ),
                  const SizedBox(height: 24),
                  GestureDetector(
                    onTap: _pickAndUploadImage,
                    child: Container(
                      width: double.infinity,
                      height: 180,
                      decoration: BoxDecoration(
                        color: ColorsManager.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: ColorsManager.primary.withOpacity(0.1),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: ColorsManager.primary.withOpacity(0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: _imageData == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: ColorsManager.primary.withOpacity(
                                      0.05,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.add_photo_alternate_outlined,
                                    size: 32,
                                    color: ColorsManager.primary,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  "Add a beautiful photo",
                                  style: GoogleFonts.outfit(
                                    color: ColorsManager.textSecondary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(22),
                              child: Image.memory(
                                _imageData!,
                                width: double.infinity,
                                height: 180,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: state is CreatePostLoading
                          ? null
                          : _submitPost,
                      icon: state is CreatePostLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: ColorsManager.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.rocket_launch_rounded),
                      label: Text(
                        state is CreatePostLoading
                            ? "PUBLISHING..."
                            : "PUBLISH STORY",
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------- Cubit ----------------
class CreatePostCubit extends Cubit<CreatePostState> {
  CreatePostCubit() : super(CreatePostInitial());

  Future<void> submitPost(
    String title,
    String content,
    String? imageUrl,
  ) async {
    if (title.isEmpty || content.isEmpty) {
      emit(CreatePostFailure("All fields are required"));
      return;
    }

    emit(CreatePostLoading());

    try {
      final author = SharedPrefsHelper().getString("userEmail") ?? "Unknown";

      await FirebaseFirestore.instance.collection("posts").add({
        'title': title,
        'content': content,
        'author': author,
        'imageUrl': imageUrl ?? '',
        'timestamp': Timestamp.now(),
      });

      emit(CreatePostSuccess());
    } catch (_) {
      emit(CreatePostFailure("Failed to create post"));
    }
  }
}

// ---------------- States ----------------
abstract class CreatePostState {}

class CreatePostInitial extends CreatePostState {}

class CreatePostLoading extends CreatePostState {}

class CreatePostSuccess extends CreatePostState {}

class CreatePostFailure extends CreatePostState {
  final String errorMessage;
  CreatePostFailure(this.errorMessage);
}
