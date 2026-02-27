import 'package:flutter/material.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

  Widget _title(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Text(t, style: const TextStyle(fontWeight: FontWeight.w700)),
  );

  Widget _para(String s) => Padding(
    padding: const EdgeInsets.only(bottom: 12.0),
    child: Text(s, style: const TextStyle(height: 1.6)),
  );

  Widget _bullet(String s) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ', style: TextStyle(fontSize: 18)),
        Expanded(child: Text(s, style: const TextStyle(height: 1.6))),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final primary = Colors.deepOrange;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        centerTitle: true,
        backgroundColor: primary,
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
                        'Terms & Conditions',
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
                  'Welcome to Amrit Bharati, a brand owned and operated by Amrit Bharati Nutri Delights Private Limited. These Terms and Conditions ("Terms") govern your use of our website www.amritbharati.com and your purchase of our products, including dry fruits, nuts, and healthy seeds.',
                ),

                _para(
                  'By accessing or using our website and services, you agree to comply with and be bound by these Terms. If you do not agree with any part of the Terms, please do not use our website.',
                ),

                _title('1. Company Information'),
                _para(
                  'Business Name: Amrit Bharati Nutri Delights Private Limited\nBrand Name: Amrit Bharati',
                ),
                _para(
                  'Survey No. 62, 1A/2A/1, Near Lake View City,\nLandmark: Korbhan City, Wadgaonshinde Road\nLohegaon, Pune-411047',
                ),
                _para(
                  'Email: customercare@amritbharati.com\nPhone: +91-9370869141',
                ),
                const SizedBox(height: 8),

                _title('2. Use of Website'),
                _bullet(
                  'You must be at least 18 years old to use this website or place an order.',
                ),
                _bullet(
                  'You agree not to use the site for any unlawful purpose or any activity that could harm our brand or interfere with the website’s operation.',
                ),
                _bullet(
                  'All content on this website including text, images, product information, and graphics are the property of Amrit Bharati Nutri Delights Private Limited and may not be copied or reproduced without written consent.',
                ),

                const SizedBox(height: 8),
                _title('3. Product Information'),
                _para(
                  'We aim to display accurate product descriptions, pricing, and images. However, actual product appearance or packaging may slightly differ due to seasonal availability or updates. All products listed are subject to availability. We reserve the right to discontinue or change products without prior notice.',
                ),

                _title('4. Orders and Payment'),
                _para(
                  'By placing an order, you agree to provide current, complete, and accurate purchase and account information. We reserve the right to refuse or cancel any order at our discretion, including for pricing errors or stock issues. All payments must be made via the available payment methods listed on the website. Your payment details are processed securely through third-party payment gateways.',
                ),

                const SizedBox(height: 8),
                _title('5. Shipping and Delivery'),
                _para(
                  'Please refer to our Shipping & Delivery Policy for detailed information on order processing, delivery timelines, and tracking.',
                ),

                const SizedBox(height: 8),
                _title('6. Returns and Refunds'),
                _para(
                  'We strive to deliver the highest quality products. Please refer to our Return & Refund Policy to understand the terms under which you may request a replacement or refund.',
                ),

                const SizedBox(height: 8),
                _title('7. Intellectual Property'),
                _para(
                  'All trademarks, logos, brand names, product names, and designs are the intellectual property of Amrit Bharati Nutri Delights Private Limited. Unauthorized use of any material from our website is strictly prohibited.',
                ),

                const SizedBox(height: 8),
                _title('8. User Reviews and Comments'),
                _para(
                  'You may post product reviews or comments on our website. By submitting reviews or feedback, you grant us the right to use, modify, and publish them for marketing or improvement purposes. Offensive, defamatory, or misleading content will be removed and may result in a ban from the site.',
                ),

                const SizedBox(height: 8),
                _title('9. Limitation of Liability'),
                _para(
                  'We are not liable for any indirect, incidental, or consequential damages that may arise from the use of our website or products. We do not guarantee uninterrupted access to the website and are not responsible for technical issues or delays beyond our control.',
                ),

                const SizedBox(height: 8),
                _title('10. Governing Law'),
                _para(
                  'These Terms shall be governed by and interpreted in accordance with the laws of India, and any disputes shall be subject to the exclusive jurisdiction of the courts of Pune, Maharashtra.',
                ),

                const SizedBox(height: 8),
                _title('11. Changes to Terms'),
                _para(
                  'We may update or revise these Terms at any time without prior notice. The revised version will be posted on this page with an updated effective date. Continued use of the website constitutes acceptance of the revised Terms.',
                ),

                const SizedBox(height: 8),
                _title('12. Contact Us'),
                _para(
                  'For any questions or concerns regarding these Terms and Conditions, you may contact us at:',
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
