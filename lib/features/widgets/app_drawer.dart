import 'package:flutter/material.dart';
import 'drawer/drawer_header.dart';
import '../about/about_page.dart';
import '../about/csr_policy_page.dart';
import '../about/privacy_policy_page.dart';
import '../about/return_refund_policy_page.dart';
import '../about/shipping_delivery_policy_page.dart';
import '../about/terms_conditions_page.dart';
import 'drawer/drawer_footer.dart';
import '../../core/utils/snackbar_utils.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  final List<Map<String, dynamic>> _companyLinks = [
    {'label': 'About Us', 'icon': Icons.info_outline},
    {'label': 'CSR Policy', 'icon': Icons.handshake_outlined},
    {'label': 'Store', 'icon': Icons.storefront},
    {'label': 'Track Order', 'icon': Icons.local_shipping},
    {'label': 'Delete Account', 'icon': Icons.delete_outline},
  ];

  final List<Map<String, dynamic>> _quickLinks = [
    {'label': 'Blog', 'icon': Icons.article_outlined},
    {'label': 'B2B & Wholesale', 'icon': Icons.business_center_outlined},
    {'label': 'Subscription', 'icon': Icons.repeat_on_outlined},
    {'label': 'Contact', 'icon': Icons.contact_page_outlined},
  ];

  final List<Map<String, dynamic>> _infoLinks = [
    {'label': 'Privacy Policy', 'icon': Icons.privacy_tip_outlined},
    {'label': 'Return & Refund Policy', 'icon': Icons.assignment_return},
    {'label': 'Shipping & Delivery Policy', 'icon': Icons.local_shipping},
    {'label': 'Terms & Conditions', 'icon': Icons.rule},
    {'label': 'FAQ', 'icon': Icons.live_help_outlined},
  ];

  // _totalAnimatedItems was removed because it was unused; animation index is
  // tracked locally in build().

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _ctrl.forward());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onLinkTap(String label) {
    Navigator.of(context).pop();
    if (label == 'About Us') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AboutPage()));
      return;
    }

    if (label == 'Track Order') {
      Navigator.of(context).pushNamed('/track-order');
      return;
    }
    // Use named routes for policy pages (registered in MaterialApp)
    if (label == 'CSR Policy') {
      Navigator.of(context).pushNamed('/csr');
      return;
    }

    if (label == 'Delete Account') {
      Navigator.of(context).pushNamed('/delete-account');
      return;
    }

    if (label == 'B2B & Wholesale') {
      Navigator.of(context).pushNamed('/b2b');
      return;
    }

    if (label == 'Subscription') {
      Navigator.of(context).pushNamed('/subscription');
      return;
    }

    if (label == 'Privacy Policy') {
      Navigator.of(context).pushNamed('/privacy');
      return;
    }

    if (label == 'Return & Refund Policy') {
      Navigator.of(context).pushNamed('/return');
      return;
    }

    if (label == 'Shipping & Delivery Policy') {
      Navigator.of(context).pushNamed('/shipping');
      return;
    }

    if (label == 'Terms & Conditions') {
      Navigator.of(context).pushNamed('/terms');
      return;
    }

    if (label == 'FAQ') {
      Navigator.of(context).pushNamed('/faq');
      return;
    }

    if (label == 'Contact') {
      Navigator.of(context).pushNamed('/contact');
      return;
    }

    SnackbarUtils.showInfoSnackbar(context, message: 'Tapped: $label');
  }

  Widget _buildAnimated(Widget child, int index) {
    final double start = (index * 0.06).clamp(0.0, 0.9);
    final double end = (start + 0.45).clamp(0.0, 1.0);
    final anim = CurvedAnimation(
      parent: _ctrl,
      curve: Interval(start, end, curve: Curves.easeOut),
    );
    return FadeTransition(
      opacity: anim,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(-0.08, 0),
          end: Offset.zero,
        ).animate(anim),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    int animIndex = 0;

    return Drawer(
      width: MediaQuery.of(context).size.width * 0.82,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const DrawerHeaderContent(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: _buildAnimated(
                        Wrap(
                          runSpacing: 10,
                          spacing: 10,
                          children: [
                            OutlinedButton.icon(
                              onPressed:
                                  () => Navigator.of(
                                    context,
                                  ).pushNamed('/profile'),
                              icon: const Icon(Icons.person_outline),
                              label: const Text('Profile'),
                            ),
                          ],
                        ),
                        animIndex++,
                      ),
                    ),

                    // Company section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Company',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    ..._companyLinks.map((it) {
                      final i = animIndex++;
                      return _buildAnimated(
                        ListTile(
                          leading: Icon(
                            it['icon'] as IconData,
                            color: Colors.deepOrange,
                          ),
                          title: Text(it['label'] as String),
                          onTap: () => _onLinkTap(it['label'] as String),
                        ),
                        i,
                      );
                    }),

                    const Divider(),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Quick Links',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    ..._quickLinks.map((it) {
                      final i = animIndex++;
                      return _buildAnimated(
                        ListTile(
                          leading: Icon(
                            it['icon'] as IconData,
                            color: Colors.deepOrange,
                          ),
                          title: Text(it['label'] as String),
                          onTap: () => _onLinkTap(it['label'] as String),
                        ),
                        i,
                      );
                    }),

                    const Divider(),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Information',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    ..._infoLinks.map((it) {
                      final i = animIndex++;
                      return _buildAnimated(
                        ListTile(
                          leading: Icon(
                            it['icon'] as IconData,
                            color: Colors.deepOrange,
                          ),
                          title: Text(it['label'] as String),
                          onTap: () => _onLinkTap(it['label'] as String),
                        ),
                        i,
                      );
                    }),
                  ],
                ),
              ),
            ),
            _buildAnimated(const DrawerFooter(), animIndex++),
          ],
        ),
      ),
    );
  }
}
