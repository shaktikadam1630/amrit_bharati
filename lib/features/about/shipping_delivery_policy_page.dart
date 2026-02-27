import 'package:flutter/material.dart';

class ShippingDeliveryPolicyPage extends StatelessWidget {
  const ShippingDeliveryPolicyPage({super.key});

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
        title: const Text('Shipping & Delivery Policy'),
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
                        'Shipping & Delivery Policy',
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
                  'At Amrit Bharati Nutri Delights Private Limited, we are committed to delivering your favorite dry fruits, nuts, and healthy seeds in a timely and efficient manner. This Shipping and Delivery Policy outlines the terms and conditions regarding the shipment of products purchased from our website.',
                ),

                _title('1. Order Processing Time'),
                _para(
                  'All orders are processed within 1–2 business days (excluding Sundays and public holidays) after receiving your order confirmation. You will receive an email or SMS notification once your order has been processed and shipped.',
                ),

                _title('2. Shipping Methods & Delivery Time'),
                _para(
                  'We partner with reliable national courier services to ensure safe and prompt delivery across India.',
                ),
                _para('Shipping Type — Estimated Delivery Time'),
                _para('Standard Shipping — 3–7 business days'),
                _para('Express Shipping — 1–3 business days'),
                _para(
                  'Note: Delivery times may vary based on your location, courier delays, or unforeseen circumstances such as weather or festivals.',
                ),

                _title('3. Shipping Coverage'),
                _bullet(
                  'We currently ship across India to all serviceable pin codes.',
                ),
                _bullet(
                  'International shipping is not available at the moment. However, we are working to expand our services globally in the near future.',
                ),

                _title('4. Order Tracking'),
                _para(
                  'Once your order is shipped, you will receive a tracking link via email/SMS. You can use this to monitor your shipment status in real time.',
                ),

                _title('5. Shipping Address & Issues'),
                _para(
                  'Please ensure that the shipping address and contact details entered during checkout are accurate and complete. Amrit Bharati Nutri Delights Private Limited is not responsible for delays or delivery issues arising from incorrect or incomplete address details.',
                ),

                _title('6. Damaged or Missing Packages'),
                _para(
                  'If your package arrives damaged or if any items are missing, please contact us within 48 hours of delivery at:',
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
                _para('Please provide:'),
                _bullet('Order number'),
                _bullet(
                  'Clear photos of the outer packaging and damaged/missing items',
                ),
                _para(
                  'We will investigate and resolve the issue at the earliest.',
                ),

                _title('7. Delays Due to Force Majeure'),
                _para(
                  'While we strive to deliver on time, deliveries may occasionally be delayed due to events beyond our control such as natural disasters, strikes, transportation disruptions, or government regulations/holidays.',
                ),

                _title('8. Contact Us'),
                _para(
                  'For any questions or concerns related to shipping and delivery, feel free to reach out to:',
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
