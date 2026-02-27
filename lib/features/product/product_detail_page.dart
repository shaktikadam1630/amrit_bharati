import 'package:flutter/material.dart';
import 'package:AmritBharati/global/global_variables.dart';
import 'models/product_model.dart';
import 'multi_image.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:html_unescape/html_unescape.dart';

class ProductDetailPage extends StatefulWidget {
  final ProductModel product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage>
    with SingleTickerProviderStateMixin {
  int _currentImage = 0;
  int _quantity = 1;
  late final TabController _tabs;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 6, vsync: this);
    _pageController = PageController(initialPage: _currentImage);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _pageController.dispose();
    super.dispose();
  }

  String _prepareHtml(String html) {
    if (html.isEmpty) return '';
    final unescaped = HtmlUnescape().convert(html);
    final mediaRegex = RegExp(
      r"""\{\{\s*media\s+url\s*=\s*['"]([^'"]+)['"]\s*\}\}""",
      caseSensitive: false,
    );
    final replaced = unescaped.replaceAllMapped(mediaRegex, (m) {
      var path = m.group(1) ?? '';
      final base =
          BaseUrl.endsWith('/')
              ? BaseUrl.substring(0, BaseUrl.length - 1)
              : BaseUrl;

      path = path.trim();
      if (path.startsWith('http://') || path.startsWith('https://')) {
        return path;
      }

      final normalized = path.startsWith('/') ? path.substring(1) : path;

      if (normalized.startsWith('media/')) {
        return '$base/$normalized';
      }

      if (normalized.startsWith('.renditions/')) {
        return '$base/media/$normalized';
      }

      if (!path.startsWith('/')) path = '/$path';
      return '$base/pub/media$path';
    });
    return replaced;
  }

  String _plainText(String html) {
    if (html.isEmpty) return '';
    final unescaped = HtmlUnescape().convert(html);
    return unescaped
        .replaceAll(RegExp(r'<[^>]*>'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  int _discountPercent(ProductModel product) {
    final cleaned = product.discount.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(cleaned) ?? 0;
  }

  double _originalPrice(ProductModel product) {
    final discount = _discountPercent(product);
    if (discount <= 0 || discount >= 100) return product.price;
    return product.price / (1 - (discount / 100));
  }

  void _activateReviewsTab() {
    if (_tabs.index != 3) {
      _tabs.animateTo(3);
    }
  }

  Widget _buildMetaChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildMetaRow(ProductModel product) {
    final chips = <Widget>[];

    if (product.weight > 0) {
      chips.add(_buildMetaChip('${product.weight.toStringAsFixed(0)} g'));
    }
    if (product.countryOfManufacture.isNotEmpty) {
      chips.add(_buildMetaChip(product.countryOfManufacture));
    }
    if (product.availability.isNotEmpty) {
      chips.add(_buildMetaChip('Availability: ${product.availability}'));
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Wrap(spacing: 8, runSpacing: 8, children: chips);
  }

  Widget _buildPriceSection(ProductModel product, {double priceSize = 24}) {
    final discount = _discountPercent(product);
    final originalPrice = _originalPrice(product);
    final hasDiscount = discount > 0 && originalPrice > product.price;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'MRP ₹${product.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: priceSize,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            if (hasDiscount) ...[
              const SizedBox(width: 10),
              Text(
                '₹${originalPrice.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            if (hasDiscount)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$discount% OFF',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            if (hasDiscount) const SizedBox(width: 10),
            Text(
              hasDiscount
                  ? 'You save ₹${(originalPrice - product.price).toStringAsFixed(0)}'
                  : 'Best price',
              style: TextStyle(
                color: hasDiscount ? Colors.black54 : Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRatingAndStock(ProductModel product) {
    final rating = product.rating;
    final reviewCount = product.reviewCount;
    final hasRating = rating != null && rating > 0;
    final reviewCountValue = reviewCount ?? 0;
    final reviewLabel = reviewCountValue == 1 ? 'Review' : 'Reviews';
    return Row(
      children: [
        Row(
          children: List.generate(5, (index) {
            final filled = hasRating ? index < rating.floor() : false;
            return Icon(
              filled ? Icons.star : Icons.star_border,
              color: Colors.deepOrange,
              size: 20,
            );
          }),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: _activateReviewsTab,
          child: Text(
            '$reviewCountValue $reviewLabel',
            style: const TextStyle(fontSize: 14, color: Colors.blue),
          ),
        ),
        const SizedBox(width: 24),
        GestureDetector(
          onTap: _activateReviewsTab,
          child: const Text(
            'Add Your Review',
            style: TextStyle(fontSize: 14, color: Colors.blue),
          ),
        ),
      ],
    );
  }

  Widget _buildVegAndStockSku(ProductModel product) {
    final inStock = product.availability != '0';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            color: Colors.white,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Pure Vegetarian',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              inStock ? 'IN STOCK' : 'OUT OF STOCK',
              style: TextStyle(
                color: inStock ? Colors.black87 : Colors.red,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'SKU#: ${product.sku}',
              style: const TextStyle(color: Colors.black54, fontSize: 15),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompareAction() {
    return Row(
      children: const [
        Icon(Icons.equalizer, size: 22, color: Colors.black54),
        SizedBox(width: 6),
        Text(
          'ADD TO COMPARE',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTiles(ProductModel product) {
    final tiles = <MapEntry<String, String>>[
      MapEntry('SKU', product.sku),
      MapEntry(
        'Weight',
        product.weight > 0 ? '${product.weight.toStringAsFixed(0)} g' : '-',
      ),
      MapEntry(
        'Origin',
        product.countryOfManufacture.isNotEmpty
            ? product.countryOfManufacture
            : '-',
      ),
    ];

    return Row(
      children:
          tiles
              .map(
                (entry) => Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.key,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          entry.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
    );
  }

  Widget _buildTrustBadges() {
    final badges = <MapEntry<IconData, String>>[
      const MapEntry(Icons.verified_user_outlined, 'Secure Payment'),
      const MapEntry(Icons.local_shipping_outlined, 'Fast Delivery'),
      const MapEntry(Icons.assignment_return_outlined, 'Easy Return'),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children:
          badges
              .map(
                (item) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(item.key, size: 16, color: Colors.deepOrange),
                      const SizedBox(width: 6),
                      Text(
                        item.value,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
    );
  }

  Widget _buildDiscountBadge(ProductModel product) {
    final discount = _discountPercent(product);
    if (discount <= 0) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.shade600,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        '$discount% OFF',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildImageCountBadge(ProductModel product) {
    if (product.images.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '${_currentImage + 1}/${product.images.length}',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(value.isEmpty ? '-' : value)),
        ],
      ),
    );
  }

  Widget _buildSpecifications(ProductModel product) {
    final hasAnySpec =
        product.sku.isNotEmpty ||
        product.weight > 0 ||
        product.size.isNotEmpty ||
        product.availability.isNotEmpty ||
        product.discount.isNotEmpty ||
        product.countryOfManufacture.isNotEmpty ||
        product.categoryIds.isNotEmpty;

    if (!hasAnySpec) {
      return const Center(child: Text('Specifications not available'));
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _specRow('SKU', product.sku),
          _specRow(
            'Weight',
            product.weight > 0 ? '${product.weight.toStringAsFixed(0)} g' : '-',
          ),
          _specRow('Size', product.size),
          _specRow('Availability', product.availability),
          _specRow(
            'Discount',
            product.discount.isNotEmpty ? '${product.discount}%' : '-',
          ),
          _specRow('Country', product.countryOfManufacture),
          _specRow(
            'Category IDs',
            product.categoryIds.isNotEmpty
                ? product.categoryIds.join(', ')
                : '-',
          ),
        ],
      ),
    );
  }

  Widget _buildReviews(ProductModel product) {
    if (product.rating == null && product.reviewCount == null) {
      return const Center(child: Text('No customer reviews available yet'));
    }

    final ratingText =
        product.rating != null ? product.rating!.toStringAsFixed(1) : '-';
    final reviewCountText =
        product.reviewCount != null ? product.reviewCount!.toString() : '-';

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$ratingText / 5',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('$reviewCountText reviews'),
        ],
      ),
    );
  }

  Widget _buildHtmlSection({
    required String title,
    required String html,
    required String emptyText,
  }) {
    if (html.isEmpty) {
      return Center(child: Text(emptyText));
    }

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Divider(color: Colors.grey.shade300, height: 1),
            const SizedBox(height: 10),
            Html(data: _prepareHtml(html)),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionSection(ProductModel product) {
    if (product.nutritionInfo.isEmpty) {
      return const Center(child: Text('Nutrition info not available'));
    }

    final preparedNutritionHtml = _prepareHtml(
      product.nutritionInfo,
    ).replaceAll(
      RegExp(r"""padding-left\s*:\s*[^;"']+;?""", caseSensitive: false),
      '',
    );

    final fallbackHtml = Html(
      data: preparedNutritionHtml,
      style: {
        'p': Style(
          textAlign: TextAlign.center,
          margin: Margins.zero,
          padding: HtmlPaddings.zero,
        ),
        'img': Style(
          display: Display.block,
          margin: Margins(left: Margin.auto(), right: Margin.auto()),
          width: Width(95, Unit.percent),
          alignment: Alignment.center,
        ),
      },
    );

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Divider(color: Colors.grey.shade300, height: 1),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    'Nutrition Info',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Expanded(
                  child: Divider(color: Colors.grey.shade300, height: 1),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (product.nutritionImageUrl.isNotEmpty)
              Center(
                child: Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxHeight: 520),
                  alignment: Alignment.center,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: InteractiveViewer(
                      child: Image.network(
                        product.nutritionImageUrl,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        errorBuilder: (context, _, __) => fallbackHtml,
                      ),
                    ),
                  ),
                ),
              )
            else
              fallbackHtml,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth > 800;

          Widget buildTabPanel({required double height}) {
            return Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Material(
                    color: Colors.transparent,
                    child: TabBar(
                      controller: _tabs,
                      isScrollable: true,
                      indicator: const BoxDecoration(color: Colors.deepOrange),
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorPadding: EdgeInsets.zero,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.black54,
                      tabs: [
                        const Tab(text: 'Description'),
                        const Tab(text: 'Benefits'),
                        const Tab(text: 'Specifications'),
                        Tab(text: 'Reviews (${product.reviewCount ?? 0})'),
                        const Tab(text: 'FAQ'),
                        const Tab(text: 'Nutrition Info'),
                      ],
                    ),
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    height: height,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: TabBarView(
                        controller: _tabs,
                        children: [
                          _buildHtmlSection(
                            title: 'Product Description',
                            html: product.description,
                            emptyText: 'Description not available',
                          ),
                          _buildHtmlSection(
                            title: 'Key Benefits',
                            html: product.benefits,
                            emptyText: 'Benefits not available',
                          ),
                          _buildSpecifications(product),
                          _buildReviews(product),
                          _buildHtmlSection(
                            title: 'Frequently Asked Questions',
                            html: product.faq,
                            emptyText: 'FAQ not available',
                          ),
                          _buildNutritionSection(product),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          if (wide) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100,
                    child: Column(
                      children: List.generate(
                        product.images.isEmpty ? 1 : product.images.length,
                        (i) {
                          final url =
                              product.images.isEmpty ? '' : product.images[i];
                          return GestureDetector(
                            onTap: () {
                              if (product.images.isNotEmpty) {
                                _pageController.animateToPage(
                                  i,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                              setState(() => _currentImage = i);
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              height: 90,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      i == _currentImage
                                          ? Colors.deepOrange
                                          : Colors.grey.shade300,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child:
                                  url.isEmpty
                                      ? const Icon(Icons.image_not_supported)
                                      : ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: MultiSourceNetworkImage(
                                          urls: buildImageCandidates(url),
                                          fit: BoxFit.cover,
                                          width: 90,
                                          height: 90,
                                        ),
                                      ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 5,
                    child: Container(
                      height: 520,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.grey[50],
                        border: Border.all(color: Colors.grey.shade200),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Center(
                              child:
                                  product.images.isEmpty
                                      ? const Icon(
                                        Icons.image_not_supported,
                                        size: 120,
                                        color: Colors.grey,
                                      )
                                      : PageView.builder(
                                        controller: _pageController,
                                        itemCount:
                                            product.images.isEmpty
                                                ? 1
                                                : product.images.length,
                                        onPageChanged:
                                            (i) => setState(
                                              () => _currentImage = i,
                                            ),
                                        itemBuilder: (context, i) {
                                          final url =
                                              product.images.isEmpty
                                                  ? ''
                                                  : product.images[i];
                                          if (url.isEmpty)
                                            return const Icon(
                                              Icons.image_not_supported,
                                              size: 120,
                                              color: Colors.grey,
                                            );
                                          return Center(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              child: MultiSourceNetworkImage(
                                                urls: buildImageCandidates(url),
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                            ),
                          ),
                          Positioned(
                            top: 12,
                            left: 12,
                            child: _buildDiscountBadge(product),
                          ),
                          Positioned(
                            right: 12,
                            bottom: 12,
                            child: _buildImageCountBadge(product),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildVegAndStockSku(product),
                        const SizedBox(height: 10),
                        _buildRatingAndStock(product),
                        const SizedBox(height: 10),
                        _buildMetaRow(product),
                        const SizedBox(height: 10),
                        _buildInfoTiles(product),
                        const SizedBox(height: 10),
                        Text(
                          _plainText(product.shortDescription),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.black87),
                        ),
                        const SizedBox(height: 12),
                        _buildPriceSection(product),
                        const SizedBox(height: 6),
                        const Text(
                          'Inclusive of all taxes',
                          style: TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _quantitySelector(),
                            const SizedBox(width: 12),
                            Expanded(child: _addToCartButton()),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.favorite_border),
                              label: const Text('Wishlist'),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.local_offer_outlined),
                              label: const Text('Offers'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildTrustBadges(),
                        const SizedBox(height: 20),
                        Expanded(child: buildTabPanel(height: 300)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          // Mobile layout
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 360,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount:
                                  product.images.isEmpty
                                      ? 1
                                      : product.images.length,
                              onPageChanged:
                                  (i) => setState(() => _currentImage = i),
                              itemBuilder: (context, i) {
                                final url =
                                    product.images.isEmpty
                                        ? ''
                                        : product.images[i];
                                if (url.isEmpty) {
                                  return Container(
                                    color: Colors.grey[200],
                                    child: const Center(
                                      child: Icon(
                                        Icons.image_not_supported,
                                        size: 72,
                                      ),
                                    ),
                                  );
                                }
                                return Center(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: MultiSourceNetworkImage(
                                      urls: buildImageCandidates(url),
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 10,
                          child: _buildDiscountBadge(product),
                        ),
                        Positioned(
                          right: 10,
                          bottom: 10,
                          child: _buildImageCountBadge(product),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildVegAndStockSku(product),
                  const SizedBox(height: 10),
                  _buildRatingAndStock(product),
                  const SizedBox(height: 10),
                  _buildMetaRow(product),
                  const SizedBox(height: 10),
                  _buildInfoTiles(product),
                  const SizedBox(height: 10),
                  Text(
                    _plainText(product.shortDescription),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black87),
                  ),
                  const SizedBox(height: 10),
                  _buildPriceSection(product, priceSize: 20),
                  const SizedBox(height: 6),
                  const Text(
                    'Inclusive of all taxes',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  _buildTrustBadges(),
                  const SizedBox(height: 10),
                  _buildCompareAction(),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _quantitySelector(),
                      const SizedBox(width: 12),
                      Expanded(child: _addToCartButton()),
                    ],
                  ),
                  const SizedBox(height: 12),
                  buildTabPanel(height: 300),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Total', style: TextStyle(color: Colors.grey[600])),
                  if (_discountPercent(widget.product) > 0)
                    Text(
                      '₹${(_originalPrice(widget.product) * _quantity).toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  Text(
                    '₹${(widget.product.price * _quantity).toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart_outlined),
              label: const Text('Buy Now'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quantitySelector() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.deepOrange),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap:
                () => setState(() {
                  if (_quantity > 1) _quantity--;
                }),
            child: Container(
              width: 38,
              height: 36,
              color: Colors.deepOrange,
              child: const Center(
                child: Text(
                  '-',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ),
          Container(
            width: 56,
            height: 36,
            alignment: Alignment.center,
            color: Colors.white,
            child: Text(
              '$_quantity',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _quantity++),
            child: Container(
              width: 38,
              height: 36,
              color: Colors.deepOrange,
              child: const Center(
                child: Text(
                  '+',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addToCartButton() {
    return SizedBox(
      height: 44,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepOrange,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          elevation: 0,
        ),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Added $_quantity item(s) to cart')),
          );
        },
        child: const Text(
          'Add to Cart',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
