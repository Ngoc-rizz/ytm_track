import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ytm_tracker/core/network/dio_client.dart';
import 'package:ytm_tracker/features/auth/service/GoogleAuthService.dart';

class User {
  final String id;
  final String displayName;
  final String? avatarUrl;

  User({required this.id, required this.displayName, this.avatarUrl});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? json['Id'] ?? '',
      displayName: json['displayName'] ?? json['DisplayName'] ?? 'User',
      avatarUrl: json['avatarUrl'] ?? json['AvatarUrl'],
    );
  }

  User copyWith({String? id, String? displayName, String? avatarUrl}) {
    return User(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}

class AuthState {
  final bool isAuthenticated;
  final bool isLoading;
  final String? errorMessage;
  final User? user;

  factory AuthState.initial() => AuthState(user: null, isAuthenticated: false);

  AuthState({
    this.isAuthenticated = false,
    this.isLoading = false,
    this.errorMessage,
    this.user,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isLoading,
    String? errorMessage,
    User? user,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AuthState> {
  final _storage = const FlutterSecureStorage();
  final DioClient _dioClient = DioClient();

  AuthNotifier() : super(AuthState()) {
    _checkExistingToken();
  }

  Future<void> fetchCurrentUser() async {
    try {
      final response = await _dioClient.dio.get('/api/user/me');

      if (response.statusCode == 200) {
        final userData = response.data;

        state = state.copyWith(
          user: User.fromJson(userData),
          isAuthenticated: true,
        );
      }
    } catch (e) {}
  }

  Future<void> _checkExistingToken() async {
    final token = await _storage.read(key: 'jwt_token');
    if (token != null) {
      state = AuthState(isAuthenticated: true);
    }
  }

  Future<void> loginWithGoogle() async {
    final googleService = GoogleAuthService();
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final token = await googleService.signInAndGetAppToken();

      if (token == null) {
        state = state.copyWith(isLoading: false);
        return;
      }

      await _storage.write(key: 'jwt_token', value: token);
      state = AuthState(isAuthenticated: true);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Google Sign-In failed',
      );
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: 'jwt_token');
    state = AuthState(isAuthenticated: false);
  }
}
