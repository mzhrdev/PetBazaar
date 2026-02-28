import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/listing.dart';

class ListingService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<String?> uploadImage(Uint8List imageBytes, String fileName) async {
    try {
      await _supabase.storage
          .from('listings')
          .uploadBinary(
            fileName,
            imageBytes,
            fileOptions: const FileOptions(upsert: true),
          );
      return _supabase.storage.from('listings').getPublicUrl(fileName);
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  Future<List<Listing>> fetchListings() async {
    final response = await _supabase
        .from('listings')
        .select()
        .order('created_at', ascending: false);
    return (response as List<dynamic>).map((e) => Listing.fromJson(e)).toList();
  }

  Stream<List<Listing>> listenToListings() {
    return _supabase
        .from('listings')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((data) {
          return data.map((e) => Listing.fromJson(e)).toList();
        });
  }

  Future<Listing> addListing(Listing listing) async {
    // Note: Assuming Supabase 'listings' table handles `id` uuid and `created_at` timestamp.
    // If our Listing model expects keeping the manual ID, we might pass it down, or let Supabase assign it.
    // For MVPs handling manual string IDs vs UUIDs:
    final newRecord = await _supabase
        .from('listings')
        .insert(listing.toJson())
        .select()
        .single();
    return Listing.fromJson(newRecord);
  }

  Future<void> updateListing(Listing listing) async {
    await _supabase
        .from('listings')
        .update(listing.toJson())
        .eq('id', listing.id);
  }

  Future<void> updateListingStatus(String listingId, String status) async {
    await _supabase
        .from('listings')
        .update({'status': status})
        .eq('id', listingId);
  }

  Future<void> deleteListing(String id) async {
    await _supabase.from('listings').delete().eq('id', id);
  }

  Future<List<Listing>> fetchMyListings(String sellerId) async {
    final response = await _supabase
        .from('listings')
        .select()
        .eq('sellerId', sellerId)
        .order('created_at', ascending: false);
    return (response as List<dynamic>).map((e) => Listing.fromJson(e)).toList();
  }

  // TODO: Add backend rule to prevent buyers from inserting listings natively using RLS.
}
