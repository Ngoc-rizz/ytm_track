import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';
import 'package:ytm_tracker/features/auth/presentation/providers/auth_provider.dart';
import 'package:ytm_tracker/features/profile/presentation/providers/profile_provider.dart';
import 'package:ytm_tracker/features/profile/widgets/avatar_picker.dart';
import 'package:ytm_tracker/features/profile/widgets/glass_container.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final currentUser = ref.read(authProvider).user;
    _nameController = TextEditingController(
      text: currentUser?.displayName ?? "",
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileProvider);
    final double uploadProgress = profileState.uploadProgress;

    final isLoading = ref.watch(
      profileProvider.select((state) => state.isLoading),
    );

    final currentUser = ref.watch(authProvider).user;

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile Settings",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F0C29),
                  Color(0xFF302B63),
                  Color(0xFF24243E),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: GlassContainer(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Edit Profile",
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),

                      AvatarPicker(defaultAvatarUrl: currentUser?.avatarUrl),
                      const SizedBox(height: 30),

                      TextField(
                        controller: _nameController,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          labelText: "Display Name",
                          labelStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white70,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Colors.white30),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () async {
                                  // 1. Kiểm tra nhanh ở client trước khi gọi API
                                  if (_nameController.text.trim().isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Tên hiển thị không được để trống!",
                                        ),
                                      ),
                                    );
                                    return;
                                  }

                                  final success = await ref
                                      .read(profileProvider.notifier)
                                      .updateProfile(
                                        displayName: _nameController.text,
                                      );

                                  if (!context.mounted) return;

                                  if (success) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Cập nhật Profile thành công!",
                                        ),
                                      ),
                                    );
                                    Navigator.pop(context);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Cập nhật thất bại. Vui lòng thử lại!",
                                        ),
                                      ),
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  "Update Profile",
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),

                      if (profileState.isLoading) ...[
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: uploadProgress > 0 ? uploadProgress : null,
                          backgroundColor: Colors.white10,
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Uploading: ${(uploadProgress * 100).toStringAsFixed(0)}%",
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.icyBlue,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
