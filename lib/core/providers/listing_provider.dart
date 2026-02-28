import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/listing.dart';
import '../services/listing_service.dart';

final listingServiceProvider = Provider<ListingService>((ref) {
  return ListingService();
});

class ListingNotifier extends StreamNotifier<List<Listing>> {
  @override
  Stream<List<Listing>> build() {
    return ref.watch(listingServiceProvider).listenToListings();
  }

  Future<void> addListing(Listing listing) async {
    try {
      await ref.read(listingServiceProvider).addListing(listing);
      // Stream automatically updates the state
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateListingStatus(String listingId, String status) async {
    try {
      await ref
          .read(listingServiceProvider)
          .updateListingStatus(listingId, status);
      // Stream automatically updates the state
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

final listingProvider = StreamNotifierProvider<ListingNotifier, List<Listing>>(
  () {
    return ListingNotifier();
  },
);
