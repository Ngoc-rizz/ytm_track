import 'dart:io';

class ProfileState {
  final File? selectedImage;
  final bool isLoading;
  final double uploadProgress;

  ProfileState({
    this.selectedImage,
    this.isLoading = false,
    this.uploadProgress = 0.0,
  });

  ProfileState copyWith({
    File? selectedImage,
    bool? isLoading,
    double? uploadProgress,
  }) {
    return ProfileState(
      selectedImage: selectedImage ?? this.selectedImage,
      isLoading: isLoading ?? this.isLoading,
      uploadProgress: uploadProgress ?? this.uploadProgress,
    );
  }
}
