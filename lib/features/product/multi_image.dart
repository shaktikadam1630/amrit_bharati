import 'package:flutter/material.dart';
import 'package:AmritBharati/global/global_variables.dart';

class MultiSourceNetworkImage extends StatefulWidget {
  final List<String> urls;
  final BoxFit fit;
  final double? width;
  final double? height;

  const MultiSourceNetworkImage({
    Key? key,
    required this.urls,
    this.fit = BoxFit.contain,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  State<MultiSourceNetworkImage> createState() =>
      _MultiSourceNetworkImageState();
}

class _MultiSourceNetworkImageState extends State<MultiSourceNetworkImage> {
  int _index = 0;

  List<String> get _urls => widget.urls;

  @override
  Widget build(BuildContext context) {
    if (_urls.isEmpty) return const Icon(Icons.image_not_supported);
    final url = _urls[_index];
    return Image.network(
      url,
      width: widget.width,
      height: widget.height,
      fit: widget.fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (context, error, stack) {
        if (_index + 1 < _urls.length) {
          Future.microtask(() => setState(() => _index++));
          return const SizedBox.shrink();
        }
        return const Icon(Icons.broken_image);
      },
    );
  }
}

List<String> buildImageCandidates(String raw) {
  if (raw.trim().isEmpty) return [];
  final r = raw.startsWith('/') ? raw : '/$raw';
  final base = BaseUrl;
  return [
    '$base/media/catalog/product$r',
    '$base/pub/media/catalog/product$r',
    '$base/media$r',
    '$base$r',
  ];
}
