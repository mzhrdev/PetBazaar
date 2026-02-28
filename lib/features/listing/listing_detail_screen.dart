import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/models/listing.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/seller_badge.dart';

class ListingDetailScreen extends StatelessWidget {
  const ListingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // In a real app, listing would be passed via arguments or routing
    // This is a placeholder for UI structure
    final dummyListing = Listing(
      id: '1',
      sellerId: 's1',
      category: 'Birds',
      breed: 'Macaw Parrot',
      price: 85000,
      city: 'Islamabad',
      description: 'Healthy blue and gold macaw parrot, 1 year old, very active and playful. DNA tested male. Cage not included.',
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Details', style: AppTextStyles.heading2),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Image
                Container(
                  height: 300,
                  color: AppColors.divider,
                  child: Center(
                    child: Icon(Icons.pets, size: 100, color: AppColors.textHint),
                  ),
                ),
                // Info
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(dummyListing.breed, style: AppTextStyles.heading1),
                          ),
                          Text(
                            'Rs ${dummyListing.price.toStringAsFixed(0)}',
                            style: AppTextStyles.heading1.copyWith(color: AppColors.primary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      Row(
                        children: [
                          Icon(Icons.location_on, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(dummyListing.city, style: AppTextStyles.subheading),
                          const SizedBox(width: 24),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.divider,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(dummyListing.category, style: AppTextStyles.body),
                          ),
                        ],
                      ),
                      
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Divider(),
                      ),
                      
                      const Text('Description', style: AppTextStyles.heading2),
                      const SizedBox(height: 8),
                      Text(dummyListing.description, style: AppTextStyles.body),
                      
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Divider(),
                      ),
                      
                      // Seller Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: AppColors.primaryLight,
                              child: const Icon(Icons.person, color: AppColors.primary),
                            ),
                            const SizedBox(width: 16),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Ali Raza', style: AppTextStyles.subheading),
                                  SizedBox(height: 4),
                                  Text('Member since 2023', style: AppTextStyles.caption),
                                ],
                              ),
                            ),
                            const SellerBadge(isVerified: true),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      CustomButton(
                        text: 'Contact Seller',
                        onPressed: () {
                          // TODO: Show contact info modal
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
