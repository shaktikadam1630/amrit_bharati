import 'package:AmritBharati/global/global_variables.dart';

class ProductModel {
  final int id;
  final String sku;
  final String name;
  final double price;
  final double weight;
  final String size;
  final String availability;
  final String discount;
  final String countryOfManufacture;
  final String shortDescription;
  final String description;
  final String benefits;
  final String faq;
  final String nutritionInfo;
  final String nutritionImageUrl;
  final double? rating;
  final int? reviewCount;
  final List<String> images;
  final List<String> categoryIds;

  ProductModel({
    required this.id,
    required this.sku,
    required this.name,
    required this.price,
    required this.weight,
    required this.size,
    required this.availability,
    required this.discount,
    required this.countryOfManufacture,
    required this.shortDescription,
    required this.description,
    required this.benefits,
    required this.faq,
    required this.nutritionInfo,
    required this.nutritionImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.images,
    required this.categoryIds,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final media = <String>[];
    try {
      if (json['media_gallery_entries'] is List) {
        for (final e in json['media_gallery_entries']) {
          if (e is Map && e['file'] != null) {
            final raw = (e['file'] as String).trim();
            media.add(raw);
          }
        }
      }
    } catch (_) {}

    if (media.isEmpty && json['custom_attributes'] is List) {
      for (final attr in json['custom_attributes']) {
        if (attr is Map && attr['attribute_code'] != null) {
          final code = attr['attribute_code'] as String;
          if ((code == 'image' ||
                  code == 'small_image' ||
                  code == 'thumbnail') &&
              attr['value'] != null) {
            media.add((attr['value'] as String).trim());
          }
        }
      }
    }

    final categories = <String>[];
    try {
      if (json['custom_attributes'] is List) {
        for (final attr in json['custom_attributes']) {
          if (attr is Map &&
              attr['attribute_code'] == 'category_ids' &&
              attr['value'] is List) {
            categories.addAll(List<String>.from(attr['value']));
          }
        }
      }
      if (json['extension_attributes'] is Map &&
          json['extension_attributes']['category_links'] is List) {
        for (final link in json['extension_attributes']['category_links']) {
          if (link is Map && link['category_id'] != null)
            categories.add('${link['category_id']}');
        }
      }
    } catch (_) {}

    String shortDesc = '';
    String desc = '';
    String benefits = '';
    String faq = '';
    String nutrition = '';
    String nutritionImageUrl = '';
    String size = '';
    String availability = '';
    String discount = '';
    String countryOfManufacture = '';
    double? rating;
    int? reviewCount;

    double? pickRating(dynamic value) {
      if (value == null) return null;
      return _normalizeRatingFromMagento(value);
    }

    int? pickCount(dynamic value) {
      if (value == null) return null;
      return int.tryParse(value.toString());
    }

    void applyReviewDataFromMap(Map source) {
      final ratingKeys = ['rating_summary', 'rating', 'avg_rating'];
      for (final key in ratingKeys) {
        final parsed = pickRating(source[key]);
        if (parsed != null) {
          rating = parsed;
          break;
        }
      }

      final countKeys = ['review_count', 'reviews_count', 'reviews', 'review'];
      for (final key in countKeys) {
        final value = source[key];
        if (value is List) {
          reviewCount = value.length;
          break;
        }
        final parsed = pickCount(value);
        if (parsed != null) {
          reviewCount = parsed;
          break;
        }
      }

      final reviewsList =
          source['reviews'] is List
              ? source['reviews'] as List
              : (source['review'] is List ? source['review'] as List : null);

      if (reviewsList != null) {
        reviewCount = reviewsList.length;
        if (rating == null && reviewsList.isNotEmpty) {
          final stars = <double>[];
          for (final item in reviewsList) {
            if (item is Map) {
              final parsed = pickRating(
                item['rating'] ?? item['rating_summary'],
              );
              if (parsed != null) stars.add(parsed);
            }
          }
          if (stars.isNotEmpty) {
            rating = stars.reduce((a, b) => a + b) / stars.length;
          }
        }
      }
    }

    applyReviewDataFromMap(json);

    if (json['extension_attributes'] is Map) {
      final extension = json['extension_attributes'] as Map;
      applyReviewDataFromMap(extension);
    }
    try {
      if (json['custom_attributes'] is List) {
        for (final attr in json['custom_attributes']) {
          if (attr is Map) {
            final code = attr['attribute_code']?.toString() ?? '';
            final value = attr['value'];

            if (attr['attribute_code'] == 'short_description' &&
                attr['value'] != null)
              shortDesc = attr['value'] as String;
            if (attr['attribute_code'] == 'description' &&
                attr['value'] != null)
              desc = attr['value'] as String;
            if (attr['attribute_code'] == 'benefits' && attr['value'] != null)
              benefits = attr['value'] as String;
            if (attr['attribute_code'] == 'faq' && attr['value'] != null)
              faq = attr['value'] as String;
            if (attr['attribute_code'] == 'nutrition_info' &&
                attr['value'] != null)
              nutrition = attr['value'] as String;
            if (attr['attribute_code'] == 'nutrition_info' &&
                attr['value'] != null) {
              nutritionImageUrl = _extractNutritionImageUrl(
                attr['value'] as String,
              );
            }

            if (code == 'size' && value != null) size = value.toString();
            if (code == 'availability' && value != null)
              availability = value.toString();
            if (code == 'discount' && value != null)
              discount = value.toString();
            if (code == 'country_of_manufacture' && value != null) {
              countryOfManufacture = value.toString();
            }
            if (code == 'rating_summary' && value != null) {
              rating = _normalizeRatingFromMagento(value);
            }
            if (code == 'rating' && value != null) {
              rating = _normalizeRatingFromMagento(value);
            }
            if ((code == 'review_count' || code == 'reviews_count') &&
                value != null) {
              reviewCount = int.tryParse(value.toString());
            }
            if ((code == 'review' || code == 'reviews') && value is List) {
              reviewCount = value.length;
            }
          }
        }
      }
    } catch (_) {}

    double price = 0.0;
    try {
      if (json['price'] != null)
        price = double.tryParse('${json['price']}') ?? 0.0;
    } catch (_) {}

    double weight = 0.0;
    try {
      if (json['weight'] != null)
        weight = double.tryParse('${json['weight']}') ?? 0.0;
    } catch (_) {}

    return ProductModel(
      id:
          json['id'] is int
              ? json['id'] as int
              : int.tryParse('${json['id']}') ?? 0,
      sku: json['sku']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      price: price,
      weight: weight,
      size: size,
      availability: availability,
      discount: discount,
      countryOfManufacture: countryOfManufacture,
      shortDescription: shortDesc,
      description: desc,
      benefits: benefits,
      faq: faq,
      nutritionInfo: nutrition,
      nutritionImageUrl: nutritionImageUrl,
      rating: rating,
      reviewCount: reviewCount,
      images: media,
      categoryIds: categories,
    );
  }

  static double? _normalizeRatingFromMagento(dynamic value) {
    final parsed = double.tryParse(value.toString());
    if (parsed == null) return null;

    if (parsed > 5) {
      final normalized = parsed / 20.0;
      return normalized.clamp(0.0, 5.0);
    }

    return parsed.clamp(0.0, 5.0);
  }

  static String _extractNutritionImageUrl(String rawValue) {
    var value = rawValue
        .replaceAll('&quot;', '"')
        .replaceAll('&#34;', '"')
        .replaceAll('&apos;', "'");

    final imgSrcMatch = RegExp(
      r'''src\s*=\s*['"]([^'"]+)['"]''',
      caseSensitive: false,
    ).firstMatch(value);

    var src = imgSrcMatch?.group(1)?.trim() ?? '';

    if (src.contains('{{') && src.contains('media')) {
      final embeddedMediaMatch = RegExp(
        r'''\{\{\s*media\s+url\s*=\s*['"]([^'"]+)['"]\s*\}\}''',
        caseSensitive: false,
      ).firstMatch(src);
      if (embeddedMediaMatch != null) {
        src = embeddedMediaMatch.group(1)?.trim() ?? src;
      }
    }

    if (src.isEmpty) {
      final mediaMatch = RegExp(
        r'''\{\{\s*media\s+url\s*=\s*['"]([^'"]+)['"]\s*\}\}''',
        caseSensitive: false,
      ).firstMatch(value);
      src = mediaMatch?.group(1)?.trim() ?? '';
    }

    if (src.isEmpty) return '';
    if (src.startsWith('http://') || src.startsWith('https://')) return src;

    final base =
        BaseUrl.endsWith('/')
            ? BaseUrl.substring(0, BaseUrl.length - 1)
            : BaseUrl;

    final normalized = src.startsWith('/') ? src.substring(1) : src;

    if (normalized.startsWith('media/')) {
      return '$base/${normalized}';
    }

    if (normalized.startsWith('.renditions/')) {
      return '$base/media/$normalized';
    }

    if (!src.startsWith('/')) src = '/$src';
    return '$base/pub/media$src';
  }

  // Keep this helper in case it's needed elsewhere — returns the first candidate.
  // ignore: unused_element
  static String _resolveMediaUrl(String raw) {
    if (raw.startsWith('http')) return raw;
    final base = BaseUrl;
    final cleaned = raw.startsWith('/') ? raw : '/$raw';
    return '$base/media/catalog/product$cleaned';
  }
}
