import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/profile_controller.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';
import 'package:multi_store/routes/routes.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Profile')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.green,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                Text('John Doe', textAlign: TextAlign.center, style: TextUtils.heading1(context)),
                const Text('customer@ukstore.com • +44 7123 456789', textAlign: TextAlign.center),
                const SizedBox(height: 24),
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.verified, color: Colors.green),
                    title: Text('Age & ID Verification Status'),
                    subtitle: Text('Verified (18+ UK Compliant - Passport ID #UK92817)'),
                    trailing: Icon(Icons.check_circle, color: Colors.green),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Saved Addresses & Add New Address Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Saved Collection Addresses',
                        style: TextUtils.heading2(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: controller.openAddAddressDialog,
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Add New'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Obx(() => Column(
                      children: List.generate(controller.savedAddresses.length, (index) {
                        final address = controller.savedAddresses[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: const Icon(Icons.location_on, color: Colors.green),
                            title: Text(address),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 20),
                                  onPressed: () => controller.openEditAddressDialog(index),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                                  onPressed: () => controller.deleteAddress(index),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    )),

                const SizedBox(height: 16),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long, color: Colors.green),
                    title: const Text('My Order History & Receipts'),
                    subtitle: const Text('View past and active click & collect orders'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () => Get.toNamed(Routes.orders),
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: controller.logout,
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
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
