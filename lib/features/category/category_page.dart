import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'category_card.dart';
import 'data/category_repository.dart';
import 'bloc/category_bloc.dart';
import 'category_detail_page.dart';
import 'category_utils.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  CategoryBloc? _injectedBloc;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();

    final repo = CategoryRepository();
    final bloc = CategoryBloc(repository: repo);
    bloc.add(LoadCategories());
    _injectedBloc = bloc;
  }

  @override
  void dispose() {
    _controller.dispose();
    _injectedBloc?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child:
            _injectedBloc == null
                ? const Center(child: CircularProgressIndicator())
                : BlocProvider.value(
                  value: _injectedBloc!,
                  child: Scaffold(
                    backgroundColor: Colors.grey.shade100,
                    body: SafeArea(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 30,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Shop by Category',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Browse our premium collections',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                              ),

                              const SizedBox(height: 30),

                              BlocBuilder<CategoryBloc, CategoryState>(
                                builder: (context, state) {
                                  if (state is CategoryLoading) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  } else if (state is CategoryLoaded) {
                                    final list =
                                        state.categories.where((c) {
                                          final name = c.name.toLowerCase();
                                          // exclude special storefront categories
                                          if (!c.isActive || c.level != 2)
                                            return false;
                                          if (name.contains('home'))
                                            return false;
                                          if (name.contains('best') &&
                                              name.contains('seller'))
                                            return false;
                                          if (name.contains('new'))
                                            return false;
                                          return true;
                                        }).toList();

                                    final width =
                                        MediaQuery.of(context).size.width;
                                    final cross =
                                        width > 1000
                                            ? 4
                                            : (width > 700 ? 3 : 2);

                                    return GridView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: list.length,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: cross,
                                            crossAxisSpacing: 18,
                                            mainAxisSpacing: 18,
                                            childAspectRatio: 1,
                                          ),
                                      itemBuilder: (context, index) {
                                        final cat = list[index];
                                        return CategoryCard(
                                          title: cat.name,
                                          icon: iconForName(cat.name),
                                          onTap: () {
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder:
                                                    (_) => CategoryDetailPage(
                                                      category: cat,
                                                    ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    );
                                  } else if (state is CategoryError) {
                                    return Center(child: Text(state.message));
                                  }

                                  return const SizedBox.shrink();
                                },
                              ),

                              const SizedBox(height: 80),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
      ),
    );
  }
}
