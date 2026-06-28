import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/features/profile/presentation/providers/profile_provider.dart';

class AvatarPicker extends ConsumerWidget {
  final String? defaultAvatarUrl;

  const AvatarPicker({super.key, this.defaultAvatarUrl});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);

    return GestureDetector(
      onTap: () => ref.read(profileProvider.notifier).pickImage(),
      child: Stack(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white24,
            backgroundImage: profileState.selectedImage != null
                ? FileImage(profileState.selectedImage!)
                : (defaultAvatarUrl != null
                          ? NetworkImage(defaultAvatarUrl!)
                          : const AssetImage('assets/default_avatar.png'))
                      as ImageProvider,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.blueAccent,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.camera_alt,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
