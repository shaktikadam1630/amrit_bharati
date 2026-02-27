import 'dart:async';

import 'package:AmritBharati/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'widgets/testimonials_section.dart';

class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final double originalPrice;
  final double rating;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.description,
  });
}

class HomePageContent extends StatefulWidget {
  const HomePageContent({super.key});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  final PageController _pageController = PageController(viewportFraction: 0.95);
  late final PageController _shopPageController;
  final List<Map<String, String>> _shopItems = [
    {'image': 'lib/assets/images/walnut.png', 'label': 'Walnuts'},
    {'image': 'lib/assets/images/raisin.png', 'label': 'Raisins'},
    {'image': 'lib/assets/images/figs.png', 'label': 'Figs'},
    {'image': 'lib/assets/images/cashew.png', 'label': 'Cashew'},
    {'image': 'lib/assets/images/almond.png', 'label': 'Almonds'},
  ];

  final List<String> _images = [
    'lib/assets/images/Banner_1.jpg',
    'lib/assets/images/Banner_2.jpg',
    'lib/assets/images/Banner3.png',
  ];

  final List<Product> _newArrivals = [
    Product(
      id: '1',
      name: 'Amrit Bharati Premium Almonds 250gm',
      image: 'lib/assets/images/dsc_3556.jpg',
      price: 251.10,
      originalPrice: 279.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
    Product(
      id: '2',
      name: 'Amrit Bharati Premium Cashews 250gm',
      image: 'lib/assets/images/dsc_3565.jpg',
      price: 287.10,
      originalPrice: 319.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
    Product(
      id: '3',
      name: 'Amrit Bharati Premium Almonds 500gm',
      image: 'lib/assets/images/dsc_3556.jpg',
      price: 476.10,
      originalPrice: 529.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
    Product(
      id: '4',
      name: 'Amrit Bharati Premium Cashews 500gm',
      image: 'lib/assets/images/dsc_3565.jpg',
      price: 548.10,
      originalPrice: 609.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
  ];

  final List<Product> _bestSellers = [
    Product(
      id: '5',
      name: 'Amrit Bharati Premium Cashews 500gm',
      image: 'lib/assets/images/dsc_3565.jpg',
      price: 548.10,
      originalPrice: 609.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
    Product(
      id: '6',
      name: 'Amrit Bharati Premium Cashews 250gm',
      image: 'lib/assets/images/dsc_3565.jpg',
      price: 287.10,
      originalPrice: 319.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
    Product(
      id: '7',
      name: 'Amrit Bharati Premium Almonds 500gm',
      image: 'lib/assets/images/dsc_3556.jpg',
      price: 476.10,
      originalPrice: 529.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
    Product(
      id: '8',
      name: 'Amrit Bharati Premium Almonds 250gm',
      image: 'lib/assets/images/dsc_3556.jpg',
      price: 251.10,
      originalPrice: 279.00,
      rating: 5.0,
      description:
          'Healthy nutritious | Affluent with high protein | Gluten Free | Crunchy & Fresh',
    ),
  ];
  int _current = 0;
  int _shopCurrent = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // initialize shop page controller to a high initial page so modulo indexing
    // gives the appearance of infinite circular scrolling
    _shopPageController = PageController(
      viewportFraction: 0.78,
      initialPage: _shopItems.length * 1000,
    );
    // Removed assignment to _shopCurrent variable
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      final next = (_current + 1) % _images.length;
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });

    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;
      if (page != _current) setState(() => _current = page);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    _shopPageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // HERO CAROUSEL
          SizedBox(
            height: 220,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _images.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          _images[index],
                          fit: BoxFit.cover,
                          errorBuilder:
                              (c, e, s) => Container(color: Colors.grey[200]),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withOpacity(0.25),
                                Colors.transparent,
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          bottom: 18,
                          right: 18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (index == 0) ...[
                                Text(
                                  'Premium Quality Cashews\nfor a Healthier You',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Indulge in the rich taste and wholesome goodness of Amrit Bharati Cashews. Freshly Harvested, Expertly Handpicked and 100% Natural - No additives.',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    height: 1.4,
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'Shop Now',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ] else if (index == 1) ...[
                                Text(
                                  'Premium Quality\nAlmonds for a Healthier\nYou',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Indulge in the rich taste and wholesome goodness of Amrit Bharati Cashews. Freshly Harvested, Expertly Handpicked and 100% Natural - No additives.',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    height: 1.4,
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'Shop Now',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ] else if (index == 2) ...[
                                Text(
                                  'Your Destination for\nPremium Quality',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Pure Goodness in Every Bite!',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Discover the rich taste of Amrit Bharati Cashews & Almonds — 100% natural, fresh, and handpicked for your health.',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    height: 1.3,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Text(
                                        'Shop Now',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.9),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: const Text(
                                        '10% DISCOUNT',
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                _images.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _current == i ? 18 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color:
                        _current == i
                            ? AppTheme.primaryOrange
                            : Colors.grey[300],
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          _buildSectionTitle('New Arrivals'),
          const SizedBox(height: 10),
          _buildProductList(context, _newArrivals),

          const SizedBox(height: 30),

          _buildSectionTitle('Best Seller'),
          const SizedBox(height: 10),
          _buildProductList(context, _bestSellers),

          const SizedBox(height: 24),

          // Shop With Us section
          const SizedBox(height: 6),
          _buildSectionTitle('Shop With Us'),
          const SizedBox(height: 14),
          _buildShopWithUsSection(context),

          const SizedBox(height: 40),

          // Testimonials section
          const TestimonialsSection(),
        ],
      ),
    );
  }

  Widget _buildShopWithUsSection(BuildContext context) {
    // Removed duplicate local items declaration, using class-level _shopItems instead

    void goPrev() {
      _shopPageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }

    void goNext() {
      _shopPageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }

    return SizedBox(
      height: 180,
      child: Stack(
        children: [
          PageView.builder(
            controller: _shopPageController,
            // no itemCount -> effectively infinite; we map index -> item via modulo
            onPageChanged:
                (p) => setState(() => _shopCurrent = p % _shopItems.length),
            padEnds: false,
            itemBuilder: (context, index) {
              final it = _shopItems[index % _shopItems.length];
              return Padding(
                padding: const EdgeInsets.only(right: 12, left: 4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Material(
                    color: AppTheme.primaryOrange,
                    child: InkWell(
                      onTap: () {},
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Image.asset(
                                it['image']!,
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (c, e, s) => const Center(
                                      child: Icon(
                                        Icons.local_grocery_store,
                                        size: 48,
                                        color: Colors.white70,
                                      ),
                                    ),
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            color: Colors.transparent,
                            child: Center(
                              child: Text(
                                it['label']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          Positioned(
            left: 6,
            top: 0,
            bottom: 0,
            child: Center(
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white70,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: const Icon(
                    Icons.chevron_left,
                    color: Colors.black87,
                    size: 20,
                  ),
                  onPressed: goPrev,
                ),
              ),
            ),
          ),

          Positioned(
            right: 6,
            top: 0,
            bottom: 0,
            child: Center(
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white70,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: const Icon(
                    Icons.chevron_right,
                    color: Colors.black87,
                    size: 20,
                  ),
                  onPressed: goNext,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildProductList(BuildContext context, List<Product> products) {
    return SizedBox(
      height: 270,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final product = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/product-detail',
                arguments: product,
              );
            },
            child: Container(
              width: 170,
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE67E22)),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Container(
                        color: Colors.grey[200],
                        child: Center(
                          child: Image.asset(
                            product.image,
                            width: 120,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '₹${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '₹${product.originalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    height: 36,
                    width: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE67E22),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text(
                        'Add to Cart',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// testimonials are included via import at the top
