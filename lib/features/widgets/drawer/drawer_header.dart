import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';
import '../../../core/utils/snackbar_utils.dart';

class DrawerHeaderContent extends StatelessWidget {
  const DrawerHeaderContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(color: Color(0xFF8B0000)),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              child: ClipOval(
                child: Image.asset(
                  'lib/assets/images/logo.jpg',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (c, e, s) =>
                          const Icon(Icons.store, size: 36, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Amrit Bharati',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Survey No. 62, 1A/2A/1, Near Lake View City,\nLohegaon, Pune - 411047',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap:
                  () => _launchEmail(context, 'customercare@amritbharati.com'),
              child: Row(
                children: [
                  const Icon(Icons.email, color: Colors.white70, size: 16),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'customercare@amritbharati.com',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            InkWell(
              onTap: () => _launchPhone(context, '+919370869141'),
              child: Row(
                children: const [
                  Icon(Icons.phone, color: Colors.white70, size: 16),
                  SizedBox(width: 8),
                  Text(
                    '+91-9370869141',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _launchEmail(BuildContext context, String email) async {
  final uri = Uri(scheme: 'mailto', path: email);
  try {
    final can = await canLaunchUrl(uri);
    if (!can) {
      await Clipboard.setData(ClipboardData(text: 'mailto:$email'));
      if (!context.mounted) return;
      SnackbarUtils.showErrorSnackbar(
        context,
        message: 'No mail app — mailto copied to clipboard',
      );
      return;
    }
    final ok = await launchUrl(uri);
    if (!ok) {
      await Clipboard.setData(ClipboardData(text: 'mailto:$email'));
      if (!context.mounted) return;
      SnackbarUtils.showErrorSnackbar(
        context,
        message: 'Failed to open mail app — mailto copied',
      );
    }
  } catch (e) {
    await Clipboard.setData(ClipboardData(text: 'mailto:$email'));
    if (!context.mounted) return;
    SnackbarUtils.showErrorSnackbar(
      context,
      message: 'Error opening mail — mailto copied',
    );
  }
}

Future<void> _launchPhone(BuildContext context, String tel) async {
  final uri = Uri(scheme: 'tel', path: tel);
  try {
    final can = await canLaunchUrl(uri);
    if (!can) {
      await Clipboard.setData(ClipboardData(text: 'tel:$tel'));
      if (!context.mounted) return;
      SnackbarUtils.showErrorSnackbar(
        context,
        message: 'No dialer — number copied to clipboard',
      );
      return;
    }
    final ok = await launchUrl(uri);
    if (!ok) {
      await Clipboard.setData(ClipboardData(text: 'tel:$tel'));
      if (!context.mounted) return;
      SnackbarUtils.showErrorSnackbar(
        context,
        message: 'Failed to open dialer — number copied',
      );
    }
  } catch (e) {
    await Clipboard.setData(ClipboardData(text: 'tel:$tel'));
    if (!context.mounted) return;
    SnackbarUtils.showErrorSnackbar(
      context,
      message: 'Error opening dialer — number copied',
    );
  }
}
