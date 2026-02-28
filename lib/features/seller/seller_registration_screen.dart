import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/providers/seller_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class SellerRegistrationScreen extends ConsumerStatefulWidget {
  const SellerRegistrationScreen({super.key});

  @override
  ConsumerState<SellerRegistrationScreen> createState() =>
      _SellerRegistrationScreenState();
}

class _SellerRegistrationScreenState
    extends ConsumerState<SellerRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final sellerState = ref.watch(sellerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Become a Seller', style: AppTextStyles.heading2),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Create your Seller Account',
                    style: AppTextStyles.heading1,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Join PetBazar to start selling pets and birds.',
                    style: AppTextStyles.bodySecondary,
                  ),
                  const SizedBox(height: 32),

                  CustomTextField(
                    label: 'Full Name',
                    controller: _nameController,
                    hintText: 'e.g. Ali Khan',
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  CustomTextField(
                    label: 'Phone Number',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    hintText: 'e.g. 03001234567',
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  CustomTextField(
                    label: 'City',
                    controller: _cityController,
                    hintText: 'e.g. Lahore',
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  CustomTextField(
                    label: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'email@example.com',
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  CustomTextField(
                    label: 'Password',
                    controller: _passwordController,
                    obscureText: true,
                    hintText: 'Enter a strong password',
                    validator: (v) => v!.length < 6 ? 'Min 6 chars' : null,
                  ),
                  const SizedBox(height: 32),

                  if (sellerState.hasError)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        'Error: ${sellerState.error}',
                        style: const TextStyle(color: AppColors.error),
                      ),
                    ),

                  CustomButton(
                    text: 'Register as Seller',
                    isLoading: sellerState.isLoading,
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        try {
                          await ref
                              .read(sellerProvider.notifier)
                              .register(
                                _nameController.text,
                                _phoneController.text,
                                _cityController.text,
                                _emailController.text,
                                _passwordController.text,
                              );
                          if (mounted) {
                            Navigator.pushReplacementNamed(
                              context,
                              '/seller_dashboard',
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Registration Error: $e')),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
