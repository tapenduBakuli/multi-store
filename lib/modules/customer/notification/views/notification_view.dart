import 'package:flutter/material.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildNotificationItem(context, 'Order Ready for Collection!', 'Your order #UK-8921 is now ready for collection at Londis Express Camden. Please bring your collection ID.', '10 mins ago'),
              _buildNotificationItem(context, 'Special Offer 🎉', 'Get £2 off any 4-pack of Lager at Costcutter Manchester today!', '2 hours ago'),
              _buildNotificationItem(context, 'ID Verification Approved', 'Your age-restricted purchasing status has been verified successfully.', '1 day ago'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(BuildContext context, String title, String body, String time) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextUtils.heading2(context)),
                Text(time, style: TextUtils.caption(context)),
              ],
            ),
            const SizedBox(height: 8),
            Text(body, style: TextUtils.bodyText(context)),
          ],
        ),
      ),
    );
  }
}
