import 'package:flutter/material.dart';

class CSRPolicyPage extends StatelessWidget {
  const CSRPolicyPage({super.key});

  Widget _sectionTitle(String t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        t,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
    );
  }

  Widget _paragraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(text, style: const TextStyle(height: 1.6, fontSize: 14)),
    );
  }

  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 18)),
          Expanded(child: Text(text, style: const TextStyle(height: 1.6))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Colors.deepOrange;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('CSR Policy'),
        backgroundColor: primary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1000),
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
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        'CSR Policy',
                        style: Theme.of(
                          context,
                        ).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                _paragraph(
                  'At Amrit Bharati Nutri Delights Private Limited, we believe that success goes beyond profits. As a responsible dry fruit company, we are committed to making a positive impact on society, the environment, and the communities we serve.',
                ),

                _sectionTitle('1. Ethical Sourcing and Fair Trade'),
                _paragraph(
                  'We ensure that our dry fruits are sourced ethically, with a focus on:',
                ),
                _bullet(
                  'Partnering with farmers and suppliers who follow fair labour practices.',
                ),
                _bullet(
                  'Promoting transparency and traceability in our supply chain.',
                ),
                _bullet(
                  'Supporting small-scale and local farmers whenever possible.',
                ),

                const SizedBox(height: 8),
                _sectionTitle('2. Sustainable Practices'),
                _paragraph(
                  'We are dedicated to minimizing our environmental footprint through:',
                ),
                _bullet(
                  'Using eco-friendly and recyclable packaging materials.',
                ),
                _bullet(
                  'Reducing waste and optimizing energy consumption across our operations.',
                ),
                _bullet(
                  'Exploring sustainable farming partnerships and organic sourcing options.',
                ),

                const SizedBox(height: 8),
                _sectionTitle('3. Community Engagement'),
                _paragraph('We actively support and uplift communities by:'),
                _bullet(
                  'Contributing a portion of our profits to local initiatives such as nutrition, education, and rural development.',
                ),
                _bullet(
                  'Conducting awareness campaigns on healthy eating and lifestyle.',
                ),
                _bullet(
                  'Collaborating with NGOs and food banks to donate dry fruits to underserved populations.',
                ),

                const SizedBox(height: 8),
                _sectionTitle('4. Employee Welfare'),
                _paragraph(
                  'Our people are at the heart of our business. We are committed to:',
                ),
                _bullet('Providing a safe, inclusive, and healthy workplace.'),
                _bullet(
                  'Supporting employee development through training and growth opportunities.',
                ),
                _bullet(
                  'Promoting work-life balance and employee wellness programs.',
                ),

                const SizedBox(height: 8),
                _sectionTitle('5. Health & Nutrition Awareness'),
                _paragraph(
                  'As a brand centered on natural and nutritious products, we:',
                ),
                _bullet(
                  'Educate customers about the health benefits of dry fruits.',
                ),
                _bullet('Promote clean labelling and honest marketing.'),
                _bullet(
                  'Innovate healthier snack options using natural ingredients.',
                ),

                const SizedBox(height: 14),
                _sectionTitle('Our Vision for a Better Tomorrow'),
                _paragraph(
                  'We envision a world where business success aligns with social and environmental progress. Our CSR initiatives are designed not just to meet compliance standards, but to reflect our genuine commitment to doing good while doing well.',
                ),

                const SizedBox(height: 8),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: Colors.black87,
                      height: 1.6,
                      fontSize: 14,
                    ),
                    children: [
                      TextSpan(
                        text:
                            'If you’d like to know more about our CSR efforts or explore partnership opportunities, please contact us at ',
                      ),
                      TextSpan(
                        text: 'customercare@amritbharati.com',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
