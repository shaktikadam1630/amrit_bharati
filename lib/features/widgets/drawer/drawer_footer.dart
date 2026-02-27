import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';
import '../../../core/utils/snackbar_utils.dart';

class DrawerFooter extends StatelessWidget {
  const DrawerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          // Display combined social image if present (non-interactive),
          // and always show tappable icon buttons wired to the social URLs.
          Image.asset(
            'lib/assets/images/footer_socials.png',
            height: 36,
            fit: BoxFit.contain,
            errorBuilder:
                (context, error, stackTrace) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed:
                    () => _launchUrl(
                      context,
                      'https://www.instagram.com/amritbharati2025/',
                    ),
                icon: SizedBox(
                  width: 28,
                  height: 28,
                  child: Image.asset(
                    'lib/assets/images/instagram.jpg',
                    fit: BoxFit.contain,
                    errorBuilder:
                        (context, error, stackTrace) =>
                            const Icon(Icons.camera_alt, color: Colors.pink),
                  ),
                ),
                tooltip: 'Instagram',
              ),
              IconButton(
                onPressed:
                    () => _launchUrl(
                      context,
                      'https://www.facebook.com/people/Amrit-Bharati-Nutri-Delights-Private-Limited/61585191025949/',
                    ),
                icon: const Icon(Icons.facebook, color: Colors.blue),
                tooltip: 'Facebook',
              ),
              IconButton(
                onPressed:
                    () => _launchUrl(context, 'https://x.com/amritbharati25'),
                icon: const Icon(Icons.alternate_email, color: Colors.black),
                tooltip: 'X',
              ),
              IconButton(
                onPressed:
                    () => _launchUrl(
                      context,
                      'https://www.youtube.com/@AmritBharatiSelect',
                    ),
                icon: SizedBox(
                  width: 28,
                  height: 28,
                  child: Image.asset(
                    'lib/assets/images/youtube.jpg',
                    fit: BoxFit.contain,
                  ),
                ),
                tooltip: 'YouTube',
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'FSSAI License No : 11525996000471',
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

Future<void> _launchUrl(BuildContext context, String urlString) async {
  final uri = Uri.parse(urlString);
  try {
    final can = await canLaunchUrl(uri);
    if (!can) {
      await Clipboard.setData(ClipboardData(text: urlString));
      if (!context.mounted) return;
      SnackbarUtils.showErrorSnackbar(
        context,
        message: 'No app available — URL copied to clipboard',
      );
      return;
    }
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      await Clipboard.setData(ClipboardData(text: urlString));
      if (!context.mounted) return;
      SnackbarUtils.showErrorSnackbar(
        context,
        message: 'Failed to open link — URL copied to clipboard',
      );
    }
  } catch (e) {
    await Clipboard.setData(ClipboardData(text: urlString));
    if (!context.mounted) return;
    SnackbarUtils.showErrorSnackbar(
      context,
      message: 'Error opening link — URL copied to clipboard',
    );
  }
}
