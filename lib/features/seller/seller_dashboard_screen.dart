import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/providers/seller_provider.dart';

class SellerDashboardScreen extends ConsumerWidget {
  const SellerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sellerState = ref.watch(sellerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Seller Dashboard', style: AppTextStyles.heading2),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.error),
            onPressed: () {
              ref.read(sellerProvider.notifier).logout();
              Navigator.pushReplacementNamed(context, '/');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: sellerState.when(
        data: (seller) {
          if (seller == null) {
            // Not logged in, redirect to registration
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/seller_registration');
              }
            });
            return const Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome, ${seller.name}!', style: AppTextStyles.heading1),
                const SizedBox(height: 8),
                Text(
                  'Manage your pet and bird listings.',
                  style: AppTextStyles.bodySecondary,
                ),
                const SizedBox(height: 32),

                // Dashboard action buttons
                Row(
                  children: [
                    Expanded(
                      child: _DashboardCard(
                        title: 'My Listings',
                        icon: Icons.list_alt,
                        color: AppColors.primary,
                        onTap: () {
                          // TODO: Navigate to list
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _DashboardCard(
                        title: 'Add New',
                        icon: Icons.add_circle_outline,
                        color: AppColors.success,
                        onTap: () {
                          Navigator.pushNamed(context, '/add_listing');
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),
                const Text('Recent Listings', style: AppTextStyles.heading2),
                // TODO: Show listings
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 16),
            Text(title, style: AppTextStyles.subheading.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
