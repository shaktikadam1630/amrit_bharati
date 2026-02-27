import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget paragraphRich(List<TextSpan> spans) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 15,
            height: 1.7,
            color: Colors.black87,
          ),
          children: spans,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        title: const Text(
          "About Us",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 900),
            margin: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepOrange, width: 1.3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Center(
                  child: Text(
                    "About Us",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Bold Welcome Line
                paragraphRich([
                  const TextSpan(
                    text:
                        "Welcome to Amrit Bharati – A Celebration of Pure Nourishment Inspired by India’s Timeless Traditions.",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ]),

                // Main Paragraph
                paragraphRich([
                  const TextSpan(text: "At "),
                  const TextSpan(
                    text: "Amrit Bharati Nutri Delights Private Limited",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                      text:
                          ", we believe that true wellness begins with what we consume – food that not only delights the senses but also nourishes the body, mind, and soul. Inspired by the sacred essence of \"Amrit\" – the nectar of immortality in Hindu tradition – and the cultural richness of Bharat, our brand is a tribute to the age-old wisdom of Indian nutrition, purity, and holistic living."),
                ]),

                const SizedBox(height: 18),

                paragraphRich([
                  const TextSpan(text: "Our name, "),
                  const TextSpan(
                    text: "Amrit Bharati",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(text: ", reflects our commitment:"),
                ]),

                const SizedBox(height: 8),

                paragraphRich([
                  const TextSpan(
                    text: "Amrit – ",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text:
                        "Symbolizing purity, vitality, and divine nourishment.",
                  ),
                ]),

                paragraphRich([
                  const TextSpan(
                    text: "Bharati – ",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text:
                        "Standing for Bhartiyata (Indianness), rooted in the diverse culinary traditions, values, and heritage of Bharat.",
                  ),
                ]),

                const SizedBox(height: 18),

                paragraphRich([
                  const TextSpan(
                      text:
                          "We are passionate about bringing you wholesome, natural, and authentically Indian food products crafted with love, care, and uncompromising quality. Our journey is guided by the belief that nutrition is not just about calories or ingredients – it is about energy, culture, and connection to our roots."),
                ]),

                paragraphRich([
                  const TextSpan(
                      text:
                          "Whether it’s traditional recipes reimagined for modern lifestyles or everyday essentials made with time-honored methods, "),
                  const TextSpan(
                    text: "Amrit Bharati",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                      text:
                          " aims to be your trusted companion on the path to healthy and joyful living."),
                ]),

                const SizedBox(height: 30),

                const Text(
                  "Our Vision",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                paragraphRich([
                  const TextSpan(
                    text:
                        "To revive and promote India’s rich nutritional heritage through products that blend tradition with trust, purity with purpose.",
                  ),
                ]),

                const SizedBox(height: 25),

                const Text(
                  "Our Mission",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                paragraphRich([
                  const TextSpan(
                    text:
                        "To deliver high-quality, culturally inspired, and nutritionally balanced food products that support a sustainable and healthy future – for individuals, families, and communities.",
                  ),
                ]),

                paragraphRich([
                  const TextSpan(
                    text:
                        "Join us in our journey to rediscover the Amrit of Bharat – one delightful bite at a time.",
                  ),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
