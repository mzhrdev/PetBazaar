import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/seller.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Seller? getCurrentUser() {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    // In a real app we'd fetch the seller row from DB here.
    // For MVP, we map the Auth User to Seller structure.
    return Seller(
      id: user.id,
      name: user.userMetadata?['name'] ?? 'User',
      phone: user.userMetadata?['phone'] ?? '',
      city: user.userMetadata?['city'] ?? '',
      email: user.email ?? '',
      isSeller:
          user.userMetadata?['isSeller'] ?? true, // True by default for MVP
    );
  }

  Future<Seller> register(
    String name,
    String phone,
    String city,
    String email,
    String password,
  ) async {
    final AuthResponse response = await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'name': name, 'phone': phone, 'city': city, 'isSeller': true},
    );

    if (response.user == null) {
      throw Exception('Registration failed.');
    }

    // Usually we would also insert into a "sellers" or "profiles" table here:
    // await _supabase.from('profiles').insert({...});

    return Seller(
      id: response.user!.id,
      name: name,
      phone: phone,
      city: city,
      email: email,
      isSeller: true,
    );
  }

  Future<Seller> login(String email, String password) async {
    final AuthResponse response = await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Login failed.');
    }

    final user = response.user!;
    return Seller(
      id: user.id,
      name: user.userMetadata?['name'] ?? 'User',
      phone: user.userMetadata?['phone'] ?? '',
      city: user.userMetadata?['city'] ?? '',
      email: user.email ?? '',
      isSeller: user.userMetadata?['isSeller'] ?? true,
    );
  }

  Future<void> logout() async {
    await _supabase.auth.signOut();
  }
}
