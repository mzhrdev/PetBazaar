import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/providers/listing_provider.dart';
import '../../core/providers/seller_provider.dart';
import '../../widgets/listing_card.dart';

class SelectedCategoryNotifier extends Notifier<String> {
  @override
  String build() => 'All Pets';

  void setCategory(String category) {
    state = category;
  }
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, String>(() {
      return SelectedCategoryNotifier();
    });

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listingsState = ref.watch(listingProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final sellerState = ref.watch(sellerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('PetBazar', style: AppTextStyles.heading2),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: AppColors.primary),
            onPressed: () {
              Navigator.pushNamed(context, '/seller_dashboard');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Tabs
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All Pets',
                    isSelected: selectedCategory == 'All Pets',
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Birds',
                    isSelected: selectedCategory == 'Birds',
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Cats',
                    isSelected: selectedCategory == 'Cats',
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Dogs',
                    isSelected: selectedCategory == 'Dogs',
                  ),
                ],
              ),
            ),
          ),
          // Listings Grid
          Expanded(
            child: listingsState.when(
              data: (listings) {
                final filteredListings = selectedCategory == 'All Pets'
                    ? listings
                    : listings
                          .where((l) => l.category == selectedCategory)
                          .toList();

                if (filteredListings.isEmpty) {
                  return const Center(
                    child: Text('No listings found for this category.'),
                  );
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 300,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: filteredListings.length,
                  itemBuilder: (context, index) {
                    return ListingCard(
                      listing: filteredListings[index],
                      onTap: () {
                        // TODO: Navigate to ListingDetailScreen
                      },
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text('Error: $err')),
            ),
          ),
        ],
      ),
      floatingActionButton: sellerState.value?.isSeller == true
          ? FloatingActionButton(
              backgroundColor: AppColors.primary,
              onPressed: () {
                Navigator.pushNamed(context, '/add_listing');
              },
              child: const Icon(Icons.add, color: Colors.white),
            )
          : const SizedBox.shrink(),
    );
  }
}

class _FilterChip extends ConsumerWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        ref.read(selectedCategoryProvider.notifier).setCategory(label);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textPrimary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
