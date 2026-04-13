import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/api_client.dart';
import '../../data/services/auth_api_service.dart';
import '../../domain/repositories/auth_repository.dart';

// Provides the ApiClient instance
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

// Provides the AuthApiService instance
final authApiServiceProvider = Provider<AuthApiService>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return AuthApiService(apiClient);
});

// Provides the AuthRepository instance
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final apiService = ref.watch(authApiServiceProvider);
  return AuthRepository(apiService);
});

// Provides the current auth state (e.g. loading, error messages)
class AuthState {
  final bool isLoading;
  final String? error;
  
  AuthState({this.isLoading = false, this.error});
  
  AuthState copyWith({bool? isLoading, String? error, bool clearError = false}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => AuthState();

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final error = await ref.read(authRepositoryProvider).login(email, password);
    state = state.copyWith(isLoading: false, error: error);
    return error == null;
  }
}

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
