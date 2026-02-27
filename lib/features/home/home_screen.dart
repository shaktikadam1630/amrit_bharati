import 'package:AmritBharati/core/theme/app_theme.dart';
import 'package:AmritBharati/features/category/category_page.dart';
import 'package:AmritBharati/features/home/bloc/home_bloc.dart';
import 'package:AmritBharati/features/home/bloc/home_event.dart';
import 'package:AmritBharati/features/home/bloc/home_state.dart';
import 'package:AmritBharati/features/home/home_content_page.dart';
import 'package:AmritBharati/features/orders/orders_page.dart';
import 'package:AmritBharati/features/widgets/app_drawer.dart';
import 'package:AmritBharati/features/widgets/home_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    // Home content will be provided via BlocBuilder to show loading/error
    SizedBox.shrink(),
    CategoryPage(),
    OrdersPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: AppTheme.primaryOrange,
        centerTitle: true,
        leading: Builder(
          builder:
              (context) => IconButton(
                icon: Image.asset(
                  'lib/assets/images/drawer.png',
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Amrit Bharati', style: TextStyle(color: Colors.white)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => Navigator.of(context).pushNamed('/profile'),
              child: ClipOval(
                child: Image.asset(
                  'lib/assets/images/profile.png',
                  width: 32,
                  height: 32,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) =>
                          const Icon(Icons.person, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: IndexedStack(
          key: ValueKey(_currentIndex),
          index: _currentIndex,
          children: [
            // Home tab: react to HomeBloc
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return Center(
                    child: ClipOval(
                      child: Image.asset(
                        'lib/assets/images/logo.jpg',
                        width: 140,
                        height: 140,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                } else if (state is HomeLoaded) {
                  return const HomePageContent();
                } else if (state is HomeError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Failed to load content: ${state.message}',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed:
                                () => context.read<HomeBloc>().add(
                                  LoadHomeEvent(),
                                ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return const HomePageContent();
              },
            ),
            // other tabs
            _pages[1],
            _pages[2],
          ],
        ),
      ),

      bottomNavigationBar: HomeFooter(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
