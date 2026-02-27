import 'package:flutter/material.dart';
// app_theme not required here

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      {
        'color': Colors.deepOrange,
        'text': """
The website was easy to navigate and checkout was smooth. I ordered a combo pack of cashews and almonds, and the quantity and quality were worth every rupee. Great value for money—I'll definitely be back for more!
""",
        'author': 'Rahul',
      },
      {
        'color': Colors.purple,
        'text': """
I recently ordered cashews and almonds from your website, and I must say, the quality is top-notch. The nuts are fresh, crunchy, and taste amazing—nothing like what you get in local stores. You've definitely earned a loyal customer!
""",
        'author': 'Pankaj Mishra',
      },
      {
        'color': Colors.teal,
        'text': """
Really authentic and good taste!!! Honestly, I just stumbled upon your site while looking for good-quality almonds online, and I'm so glad I did. The whole process was easy, and the quality really surprised me — in a good way! Definitely beats buying from the supermarket.
""",
        'author': 'Nikhil',
      },
    ];

    return Column(
      children: [
        const SizedBox(height: 28),
        Center(
          child: Text(
            'Why Our Customers Love Us',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final columns = width >= 1100 ? 3 : (width >= 700 ? 2 : 1);
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 16,
                mainAxisSpacing: 18,
                childAspectRatio: columns == 1 ? 1.4 : 1.0,
              ),
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final c = cards[index];
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: c['color'] as Color,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            offset: Offset(8, 8),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // top decorative bar
                          Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              width: 56,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Expanded(
                            child: Text(
                              c['text'] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                height: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text(
                              c['author'] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 8,
                      bottom: -22,
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white.withOpacity(0.85),
                        child: const Icon(
                          Icons.person,
                          size: 34,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
        const SizedBox(height: 30),
        // badges row (use existing assets as graceful fallback to avoid missing-asset errors)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Image.asset(
                'lib/assets/images/logo1.png',
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder:
                    (c, e, s) =>
                        const Icon(Icons.shield, size: 44, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Image.asset(
                'lib/assets/images/logo2.png',
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder:
                    (c, e, s) => const Icon(
                      Icons.play_circle_fill,
                      size: 44,
                      color: Colors.grey,
                    ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Image.asset(
                'lib/assets/images/logo3.png',
                width: 64,
                height: 64,
                fit: BoxFit.contain,
                errorBuilder:
                    (c, e, s) => const Icon(
                      Icons.grid_view,
                      size: 44,
                      color: Colors.grey,
                    ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Image.asset(
                'lib/assets/images/logo4.png',
                width: 64,
                height: 64,
                fit: BoxFit.contain,
                errorBuilder:
                    (c, e, s) =>
                        const Icon(Icons.flag, size: 44, color: Colors.grey),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
