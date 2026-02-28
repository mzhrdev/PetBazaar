import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/seller.dart';
import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

class SellerNotifier extends AsyncNotifier<Seller?> {
  @override
  Future<Seller?> build() async {
    return ref.watch(authServiceProvider).getCurrentUser();
  }

  Future<void> register(
    String name,
    String phone,
    String city,
    String email,
    String password,
  ) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(authServiceProvider)
          .register(name, phone, city, email, password),
    );
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(authServiceProvider).login(email, password),
    );
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(authServiceProvider).logout();
      return null;
    });
  }
}

final sellerProvider = AsyncNotifierProvider<SellerNotifier, Seller?>(() {
  return SellerNotifier();
});
