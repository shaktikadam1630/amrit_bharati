import 'package:flutter/material.dart';

class ReturnRefundPolicyPage extends StatelessWidget {
  const ReturnRefundPolicyPage({super.key});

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
        title: const Text('Return & Refund Policy'),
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
                        'Return & Refund Policy',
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
                  'At Amrit Bharati Nutri Delights Private Limited, we take great pride in offering high-quality dry fruits, nuts, and healthy seeds under our brand Amrit Bharati. Customer satisfaction is our priority, and we strive to ensure that your experience with us is seamless and trustworthy.',
                ),

                _para(
                  'Please read our Return and Refund Policy carefully before making a purchase.',
                ),

                _title('1. Returns Eligibility'),
                _para(
                  'Due to the perishable and consumable nature of our products, we do not accept returns once the product has been delivered, except in the following cases:',
                ),
                _bullet('You received the wrong product'),
                _bullet('The product was damaged during transit'),
                _bullet(
                  'The product has expired or is of poor quality upon opening (with valid proof)',
                ),

                _para(
                  'To be eligible for a return, the following conditions must be met:',
                ),
                _bullet(
                  'The issue must be reported within 48 hours of receiving the product.',
                ),
                _bullet(
                  'The product must be unopened, unused, and in its original packaging.',
                ),
                _bullet(
                  'You must provide a clear photo or video of the product and the issue.',
                ),

                _title('2. How to Request a Return or Replacement'),
                _para(
                  'To request a return or replacement, please contact our support team at:',
                ),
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
                const SizedBox(height: 8),
                _para('Please include:'),
                _bullet('Your order number'),
                _bullet('A brief description of the issue'),
                _bullet(
                  'Supporting photos or video of the product and packaging',
                ),
                _para(
                  'Our team will review your request and respond within 2 business days.',
                ),

                _title('3. Refunds (if applicable)'),
                _para(
                  'Once your return request is approved, we will initiate:',
                ),
                _bullet('A replacement shipment (preferred option), OR'),
                _bullet('A refund to your original payment method'),
                _para(
                  'Refunds (if applicable) will be processed within 5-7 business days after confirmation.',
                ),
                _para(
                  'Note: Shipping charges (if any) are non-refundable unless the return is due to a company error (e.g., wrong or damaged product sent).',
                ),

                _title('4. Non-Returnable Items'),
                _para('We do not accept returns or offer refunds for:'),
                _bullet('Products reported after 48 hours of delivery'),
                _bullet('Opened or partially used items'),
                _bullet(
                  'Items damaged due to improper handling after delivery',
                ),

                _title('5. Cancellations'),
                _para(
                  'Orders can be cancelled only if they have not been processed or shipped. Once shipped, the order cannot be cancelled. To cancel an order, contact us as soon as possible at the provided customer support details.',
                ),

                _title('6. Contact Us'),
                _para(
                  'If you have any questions or concerns regarding this policy, please feel free to reach out:',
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
