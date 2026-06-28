import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart' as dio;
import 'package:ytm_tracker/core/network/dio_client.dart';
import 'package:ytm_tracker/features/auth/presentation/providers/auth_provider.dart';
import 'package:ytm_tracker/features/profile/presentation/providers/state/profile_state.dart';

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((
  ref,
) {
  return ProfileNotifier(ref);
});

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier(this.ref) : super(ProfileState());

  final Ref ref;
  final ImagePicker _picker = ImagePicker();
  final DioClient _dioClient = DioClient();

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 40,
      maxWidth: 600,
      maxHeight: 600,
    );
    if (image != null) {
      state = state.copyWith(selectedImage: File(image.path));
    }
  }

  Future<bool> updateProfile({required String displayName}) async {
    if (displayName.trim().isEmpty) {
      return false;
    }

    state = state.copyWith(isLoading: true, uploadProgress: 0.0);

    try {
      dio.FormData formData = dio.FormData.fromMap({
        "DisplayName": displayName.trim(),
        if (state.selectedImage != null)
          "AvatarFile": await dio.MultipartFile.fromFile(
            state.selectedImage!.path,
            filename: "avatar.jpg",
          ),
      });

      final response = await _dioClient.dio.put(
        '/api/user/profile',
        data: formData,
        onSendProgress: (sent, total) {
          if (total <= 0) {
            state = state.copyWith(uploadProgress: 0.0);
            return;
          }
          double progress = sent / total;
          state = state.copyWith(uploadProgress: progress);
        },
      );
      if (response.statusCode == 200) {
        await ref.read(authProvider.notifier).fetchCurrentUser();

        return true;
      }
    } catch (e) {
      debugPrint("Lỗi Riverpod update profile: $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }
}
