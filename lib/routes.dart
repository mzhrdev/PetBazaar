import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';
import 'features/seller/seller_registration_screen.dart';
import 'features/seller/seller_dashboard_screen.dart';
import 'features/listing/add_listing_screen.dart';
import 'features/listing/listing_detail_screen.dart';
import 'features/admin/admin_dashboard_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String sellerRegistration = '/seller_registration';
  static const String sellerDashboard = '/seller_dashboard';
  static const String addListing = '/add_listing';
  static const String listingDetail = '/listing_detail';
  static const String adminDashboard = '/admin';

  static Map<String, WidgetBuilder> get routes => {
    home: (context) => const HomeScreen(),
    sellerRegistration: (context) => const SellerRegistrationScreen(),
    sellerDashboard: (context) => const SellerDashboardScreen(),
    addListing: (context) => const AddListingScreen(),
    listingDetail: (context) => const ListingDetailScreen(),
    adminDashboard: (context) => const AdminDashboardScreen(),
  };
}
