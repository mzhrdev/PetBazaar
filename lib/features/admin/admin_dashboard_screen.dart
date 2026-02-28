import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/providers/listing_provider.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listingsState = ref.watch(listingProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Admin Dashboard', style: AppTextStyles.heading2),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sidebar
          Container(
            width: 250,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SidebarItem(
                  icon: Icons.people,
                  title: 'All Sellers',
                  isSelected: false,
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.list_alt,
                  title: 'All Listings',
                  isSelected: false,
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.check_circle_outline,
                  title: 'Approvals',
                  isSelected: true,
                  onTap: () {},
                ),
              ],
            ),
          ),

          // Main Content Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pending Approvals',
                    style: AppTextStyles.heading1,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Review and approve new pet listings before they go live.',
                    style: AppTextStyles.bodySecondary,
                  ),
                  const SizedBox(height: 32),

                  // Table/Grid of listings
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: listingsState.when(
                        data: (listings) {
                          // For admin, we show pending first
                          final pendingListings = listings
                              .where((l) => l.status == 'Pending')
                              .toList();
                          final approvedListings = listings
                              .where((l) => l.status == 'Approved')
                              .toList();
                          final allListings = [
                            ...pendingListings,
                            ...approvedListings,
                          ];

                          if (allListings.isEmpty) {
                            return const Center(
                              child: Text('No listings found in the system.'),
                            );
                          }

                          return ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: allListings.length,
                            separatorBuilder: (context, index) =>
                                const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final listing = allListings[index];
                              final isPending = listing.status == 'Pending';

                              return ListTile(
                                leading: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.divider,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.pets,
                                    color: AppColors.textHint,
                                  ),
                                ),
                                title: Text(
                                  '${listing.breed} (${listing.category})',
                                  style: AppTextStyles.subheading,
                                ),
                                subtitle: Text(
                                  'Rs ${listing.price.toStringAsFixed(0)} • ${listing.city}',
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isPending
                                            ? AppColors.warning.withOpacity(0.1)
                                            : AppColors.success.withOpacity(
                                                0.1,
                                              ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text(
                                        listing.status,
                                        style: TextStyle(
                                          color: isPending
                                              ? AppColors.warning
                                              : AppColors.success,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    if (isPending) ...[
                                      IconButton(
                                        icon: const Icon(
                                          Icons.check_circle,
                                          color: AppColors.success,
                                        ),
                                        tooltip: 'Approve',
                                        onPressed: () {
                                          ref
                                              .read(listingProvider.notifier)
                                              .updateListingStatus(
                                                listing.id,
                                                'Approved',
                                              );
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(
                                          Icons.cancel,
                                          color: AppColors.error,
                                        ),
                                        tooltip: 'Reject',
                                        onPressed: () {
                                          ref
                                              .read(listingProvider.notifier)
                                              .updateListingStatus(
                                                listing.id,
                                                'Rejected',
                                              );
                                        },
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (err, stack) =>
                            Center(child: Text('Error: $err')),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? AppColors.primaryLight.withOpacity(0.3)
                : (_isHovered
                      ? AppColors.primaryLight.withOpacity(0.1)
                      : Colors.transparent),
            border: Border(
              right: BorderSide(
                color: widget.isSelected
                    ? AppColors.primary
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Row(
            children: [
              Icon(
                widget.icon,
                color: widget.isSelected
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
              const SizedBox(width: 16),
              Text(
                widget.title,
                style: AppTextStyles.body.copyWith(
                  color: widget.isSelected
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  fontWeight: widget.isSelected
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
