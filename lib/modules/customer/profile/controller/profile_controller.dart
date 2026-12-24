import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class ProfileController extends GetxController {
  RxList<String> savedAddresses = <String>[
    'Flat 4, 10 Baker Street, London W1U 3BW (Default)',
    '124 Camden High Street, London NW1 0LU',
  ].obs;

  final addressController = TextEditingController();

  void openAddAddressDialog() {
    addressController.clear();
    Get.dialog(
      AlertDialog(
        title: const Text('Add New Collection Address'),
        content: TextField(
          controller: addressController,
          decoration: const InputDecoration(
            labelText: 'Enter Address & UK Postcode',
            hintText: 'e.g., 221B Baker Street, London NW1 6XE',
            border: OutlineInputBorder(),
          ),
          maxLines: 2,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (addressController.text.trim().isEmpty) {
                AppSnackbar.showError('Error', 'Address cannot be empty');
                return;
              }
              savedAddresses.add(addressController.text.trim());
              AppSnackbar.showSuccess('Address Added', 'New address saved successfully');
              Get.back();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void openEditAddressDialog(int index) {
    addressController.text = savedAddresses[index];
    Get.dialog(
      AlertDialog(
        title: const Text('Edit Address'),
        content: TextField(
          controller: addressController,
          decoration: const InputDecoration(
            labelText: 'Address & UK Postcode',
            border: OutlineInputBorder(),
          ),
          maxLines: 2,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (addressController.text.trim().isEmpty) {
                AppSnackbar.showError('Error', 'Address cannot be empty');
                return;
              }
              savedAddresses[index] = addressController.text.trim();
              savedAddresses.refresh();
              AppSnackbar.showSuccess('Address Updated', 'Address updated successfully');
              Get.back();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void deleteAddress(int index) {
    if (savedAddresses.length <= 1) {
      AppSnackbar.showError('Cannot Delete', 'You must keep at least one collection address.');
      return;
    }
    savedAddresses.removeAt(index);
    AppSnackbar.showSuccess('Deleted', 'Address removed successfully');
  }

  void logout() {
    Get.offAllNamed(Routes.login);
  }
}
