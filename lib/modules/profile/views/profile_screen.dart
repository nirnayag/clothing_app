import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../routes/app_pages.dart';
import '../controllers/profile_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _profileController = Get.find<ProfileController>();
  
  @override
  void initState() {
    super.initState();
    _profileController.fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // Navigate to edit profile screen
            },
          ),
        ],
      ),
      body: Obx(() {
        if (_profileController.isLoading) {
          return const LoadingIndicator();
        }

        final user = _profileController.user.value;
        if (user == null) {
          return const Center(
            child: Text('Failed to load profile'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(user.name, user.email),
              const SizedBox(height: 24),
              _buildSectionTitle('Account Information'),
              _buildInfoItem('Name', user.name),
              _buildInfoItem('Email', user.email),
              _buildInfoItem('Phone', user.phone),
              const SizedBox(height: 24),
              _buildSectionTitle('My Orders'),
              _buildActionButton(
                'View All Orders',
                Icons.shopping_bag_outlined,
                () => Get.toNamed(Routes.ORDERS),
              ),
              const SizedBox(height: 16),
              _buildSectionTitle('My Wishlist'),
              _buildActionButton(
                'View Wishlist',
                Icons.favorite_border,
                () => Get.toNamed(Routes.WISHLIST),
              ),
              const SizedBox(height: 16),
              _buildSectionTitle('Settings'),
              _buildActionButton(
                'Addresses',
                Icons.location_on_outlined,
                () {
                  // Navigate to addresses screen
                },
              ),
              const SizedBox(height: 12),
              _buildActionButton(
                'Notifications',
                Icons.notifications_outlined,
                () {
                  // Navigate to notifications screen
                },
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Logout',
                onPressed: () async {
                  final result = await _profileController.logout();
                  if (result) {
                    Get.offAllNamed(Routes.LOGIN);
                  }
                },
                type: ButtonType.outline,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildProfileHeader(String name, String email) {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.2),
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : 'U',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            email,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppTheme.primaryColor,
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const Spacer(),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
