import 'package:AmritBharati/features/home/home_content_page.dart';
import 'product_detail_page.dart';
import 'multi_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/product_bloc.dart';
import 'bloc/product_event.dart';
import 'bloc/product_state.dart';
import 'product_repository.dart';
import 'models/product_model.dart';

class ProductListPage extends StatefulWidget {
  final String? categoryId;
  final String? title;

  const ProductListPage({Key? key, this.categoryId, this.title})
    : super(key: key);

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  late final ProductRepository _repo;

  @override
  void initState() {
    super.initState();
    _repo = ProductRepository();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) =>
              ProductBloc(_repo)
                ..add(LoadProducts(categoryId: widget.categoryId)),
      child: Scaffold(
        appBar: AppBar(title: Text(widget.title ?? 'Products')),
        body: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            if (state is ProductLoading)
              return const Center(child: CircularProgressIndicator());
            if (state is ProductError)
              return Center(child: Text('Error: ${state.message}'));
            if (state is ProductLoaded) return _buildGrid(state.products);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildGrid(List<ProductModel> items) {
    if (items.isEmpty) return const Center(child: Text('No products found'));
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final p = items[i];
        final thumb = p.images.isNotEmpty ? p.images.first : '';
        return GestureDetector(
          onTap:
              () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(product: p),
                ),
              ),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child:
                        thumb.isEmpty
                            ? Container(
                              color: Colors.grey[200],
                              child: const Center(
                                child: Icon(Icons.image_not_supported),
                              ),
                            )
                            :
                            // try multiple backend candidates for thumbnails
                            MultiSourceNetworkImage(
                              urls: buildImageCandidates(thumb),
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '₹ ${p.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.deepOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
