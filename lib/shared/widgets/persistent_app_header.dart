import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';
import 'package:ytm_tracker/features/auth/presentation/providers/auth_provider.dart';

class PersistentAppHeader extends ConsumerWidget {
  final String title;
  final ValueChanged<String>? onMenuSelected;

  const PersistentAppHeader({
    super.key,
    required this.title,
    this.onMenuSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(authProvider).user;
    final avatarUrl = currentUser?.avatarUrl;

    return Container(
      color: AppColors.inkBlack,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16.0,
        right: 16.0,
        bottom: 8.0,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.azureMist,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          const SizedBox(width: 8),

          PopupMenuButton<String>(
            onSelected: (value) {
              if (onMenuSelected != null) {
                onMenuSelected!(value);
              }
            },
            color: AppColors.cardSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),

            offset: const Offset(0, 40),

            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (currentUser?.displayName != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      currentUser!.displayName,
                      style: const TextStyle(
                        color: AppColors.azureMist,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.twilightIndigo,
                  backgroundImage: (avatarUrl != null && avatarUrl.isNotEmpty)
                      ? NetworkImage(avatarUrl)
                      : null,
                  child: (avatarUrl == null || avatarUrl.isEmpty)
                      ? const Icon(
                          Icons.person,
                          size: 18,
                          color: AppColors.azureMist,
                        )
                      : null,
                ),
              ],
            ),

            itemBuilder: (BuildContext context) => [
              const PopupMenuItem<String>(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(
                      Icons.person_rounded,
                      color: AppColors.azureMist,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Edit Profile',
                      style: TextStyle(color: AppColors.azureMist),
                    ),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(
                      Icons.settings_rounded,
                      color: AppColors.azureMist,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'System Settings',
                      style: TextStyle(color: AppColors.azureMist),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(
                      Icons.logout_rounded,
                      color: Colors.redAccent,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Text('Log Out', style: TextStyle(color: Colors.redAccent)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
