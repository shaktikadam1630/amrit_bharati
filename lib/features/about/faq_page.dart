import 'package:flutter/material.dart';

class FAQPage extends StatelessWidget {
  const FAQPage({super.key});

  Widget _question(String q) => Padding(
    padding: const EdgeInsets.only(top: 12.0, bottom: 6.0),
    child: Text(q, style: const TextStyle(fontWeight: FontWeight.w700)),
  );

  Widget _answer(String a) => Padding(
    padding: const EdgeInsets.only(bottom: 10.0),
    child: Text(a, style: const TextStyle(height: 1.6)),
  );

  Widget _bullet(String t) => Padding(
    padding: const EdgeInsets.only(left: 12.0, bottom: 8.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ', style: TextStyle(fontSize: 16)),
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
        title: const Text('FAQ'),
        backgroundColor: primary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 900),
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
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
                  child: Text(
                    'FAQ',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                _question('1. What is Amrit Bharati?'),
                _answer(
                  'Amrit Bharati is a premium brand by Amrit Bharati Nutri Delights Private Limited, offering a wide range of high-quality dry fruits, nuts, and healthy seeds. We are committed to bringing you natural, nutritious, and responsibly sourced products that promote a healthy lifestyle.',
                ),

                _question(
                  '2. Are your products natural and free from additives?',
                ),
                _answer(
                  'Yes, all our products are carefully selected and processed with minimal intervention. We ensure they are free from artificial colors, preservatives, and additives, unless specifically mentioned.',
                ),

                _question('3. How can I place an order?'),
                _answer(
                  'You can place an order directly on our website by selecting your desired products, adding them to the cart, and proceeding to checkout. We offer secure payment options for a smooth shopping experience.',
                ),

                _question('4. Do you ship across India?'),
                _answer(
                  'Yes, we deliver our products all over India through reliable courier partners. For more details, please refer to our Shipping & Delivery Policy.',
                ),

                _question('5. How long will it take to receive my order?'),
                _answer(
                  'Orders are usually processed within 1–2 business days and delivered within 3–7 business days, depending on your location. You will receive tracking details once your order is shipped.',
                ),

                _question('6. How can I track my order?'),
                _answer(
                  'Once your order is dispatched, you will receive a tracking ID and link via email or SMS. You can also log into your account on our website to check the order status.',
                ),

                _question(
                  '7. What should I do if I receive a damaged or wrong product?',
                ),
                _answer(
                  'If you receive a damaged or incorrect item, please contact us within 48 hours of delivery with photos or videos of the issue. We will arrange a replacement or refund as per our Return & Refund Policy.',
                ),

                _question('8. Do you offer bulk or corporate orders?'),
                _answer(
                  'Yes, we do accept bulk, wholesale, and corporate gifting orders. Please reach out to us at\n\nEmail: customercare@amritbharati.com\nPhone: +91-9370869141\n\nor through our Contact Us page for customized quotes.',
                ),

                _question('9. What payment methods are accepted?'),
                _answer(
                  'We accept all major credit/debit cards, UPI, net banking, and wallet payments through secure payment gateways. Cash on Delivery (COD) is available on select orders.',
                ),

                _question('10. Are your products FSSAI certified?'),
                _answer(
                  'Yes, all our products are packaged and sold in compliance with FSSAI guidelines, ensuring safety, hygiene, and quality standards.',
                ),

                _question('11. How should I store the dry fruits and seeds?'),
                _answer('To maintain freshness:'),
                _bullet('Store in a cool, dry, airtight container'),
                _bullet('Keep away from direct sunlight and moisture'),
                _bullet('Refrigeration is recommended for long-term storage'),

                _question('12. Do you offer discounts or loyalty programs?'),
                _answer(
                  'We occasionally run special offers, discounts, and festive deals. Subscribe to our newsletter or follow us on social media to stay updated.',
                ),

                _question(
                  '13. Can I cancel or modify my order after placing it?',
                ),
                _answer(
                  'Orders can be modified or cancelled only before dispatch. Once shipped, cancellations are not possible. Contact us quickly at the customer care details if you need assistance.',
                ),

                _question('14. How can I contact customer support?'),
                _answer(
                  'For any queries or assistance, feel free to reach out to us:\n\nEmail: customercare@amritbharati.com\nPhone: +91-9370869141\nWorking Hours: Mon–Sat, 10 AM – 6 PM',
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
