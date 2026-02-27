import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  Widget _sectionTitle(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Text(t, style: const TextStyle(fontWeight: FontWeight.w700)),
  );

  Widget _para(String s) => Padding(
    padding: const EdgeInsets.only(bottom: 12.0),
    child: Text(s, style: const TextStyle(height: 1.6)),
  );

  Widget _bullet(String t) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ', style: TextStyle(fontSize: 18)),
        Expanded(child: Text(t, style: const TextStyle(height: 1.6))),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final primary = Colors.deepOrange;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: primary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1000),
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: primary, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        'Privacy Policy',
                        style: Theme.of(
                          context,
                        ).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                _para(
                  'Welcome to Amrit Bharati Nutri Delights Private Limited ("Company", "we", "our", or "us"). We are committed to protecting your privacy and ensuring that your personal information is handled in a safe and responsible manner.',
                ),

                _para(
                  'This Privacy Policy outlines how we collect, use, disclose, and safeguard your information when you visit our website [www.amritbharati.com] (the "Site"). Please read this policy carefully. By using the Site, you agree to the practices described in this Privacy Policy.',
                ),

                _sectionTitle('1. Information We Collect'),
                _para('We may collect the following types of information:'),

                const SizedBox(height: 6),
                const Text(
                  'a. Personal Information',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                _para(
                  'When you visit our Site, place an order, subscribe to our newsletter, or contact us, we may collect personal details such as:',
                ),
                _bullet('Full Name'),
                _bullet('Email Address'),
                _bullet('Phone Number'),
                _bullet('Shipping & Billing Address'),
                _bullet(
                  'Payment Information (processed securely through third-party gateways)',
                ),

                const SizedBox(height: 8),
                const Text(
                  'b. Non-Personal Information',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                _para(
                  'This includes information that does not identify you personally but may include:',
                ),
                _bullet('Browser type and version'),
                _bullet('IP address'),
                _bullet('Pages visited and time spent'),
                _bullet('Device type'),
                _bullet('Cookies and usage data'),

                const SizedBox(height: 10),
                _sectionTitle('2. How We Use Your Information'),
                _para(
                  'We use the information we collect for purposes such as:',
                ),
                _bullet('Processing orders and delivering products'),
                _bullet(
                  'Sending updates, promotions, or newsletters (with your consent)',
                ),
                _bullet('Improving website functionality and user experience'),
                _bullet(
                  'Responding to your inquiries or customer service requests',
                ),
                _bullet('Ensuring website security and fraud prevention'),

                const SizedBox(height: 10),
                _sectionTitle('3. Sharing of Information'),
                _para(
                  'We do not sell, trade, or rent your personal information to others. We may share your information with:',
                ),
                _bullet(
                  'Trusted third-party service providers (e.g., payment gateways, logistics partners) who assist in our business operations',
                ),
                _bullet(
                  'Government or legal authorities when required to comply with legal obligations',
                ),
                const SizedBox(height: 6),
                _para(
                  'All third parties are obligated to protect your data and use it only for the intended purpose.',
                ),

                const SizedBox(height: 10),
                _sectionTitle('4. Cookies and Tracking Technologies'),
                _para(
                  'We use cookies to enhance your browsing experience. Cookies help us understand user behavior, remember preferences, and improve site performance.',
                ),
                _para(
                  'You can choose to disable cookies through your browser settings, but some parts of the Site may not function properly as a result.',
                ),

                const SizedBox(height: 10),
                _sectionTitle('5. Data Security'),
                _para(
                  'We take appropriate security measures to protect your personal data from unauthorized access, disclosure, alteration, or destruction. Our website uses SSL encryption and secure payment gateways to safeguard transactions.',
                ),

                const SizedBox(height: 10),
                _sectionTitle('6. Your Rights and Choices'),
                _para('You have the right to:'),
                _bullet('Access, update, or delete your personal data'),
                _bullet('Opt-out of receiving marketing emails'),
                _bullet(
                  'Request information about how your data is being used',
                ),
                const SizedBox(height: 6),
                _para('To exercise these rights, please contact us at:'),
                const SizedBox(height: 6),
                const Text(
                  'Email: customercare@amritbharati.com',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Phone: +91-9370869141',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 10),
                _sectionTitle('7. Third-Party Links'),
                _para(
                  'Our website may contain links to third-party websites. We are not responsible for the content or privacy practices of these sites. We encourage you to read their privacy policies before submitting any personal data.',
                ),

                const SizedBox(height: 10),
                _sectionTitle('8. Children’s Privacy'),
                _para(
                  'Our website and products are not intended for children under the age of 18. We do not knowingly collect personal data from children. If you believe a child has provided us with personal data, please contact us to remove the information.',
                ),

                const SizedBox(height: 10),
                _sectionTitle('9. Changes to This Privacy Policy'),
                _para(
                  'We reserve the right to update or modify this Privacy Policy at any time. Changes will be posted on this page with an updated "Effective Date." We encourage you to review this policy periodically.',
                ),

                const SizedBox(height: 10),
                _sectionTitle('10. Contact Us'),
                _para(
                  'If you have any questions about this Privacy Policy or our data practices, please contact us at:',
                ),

                const SizedBox(height: 6),
                const Text(
                  'Amrit Bharati Nutri Delights Private Limited',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text('Survey No. 62, 1A/2A/1, Near Lake View City,'),
                const Text('Landmark: Korbhan City, Wadgaonshinde Road'),
                const Text('Lohegaon, Pune-411047'),

                const SizedBox(height: 10),
                const Text(
                  'Email: customercare@amritbharati.com',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Phone: +91-9370869141',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
