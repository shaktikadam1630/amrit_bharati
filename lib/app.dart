// lib/app.dart
import 'package:AmritBharati/data/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/home/bloc/home_bloc.dart';
import 'features/home/data/repositories/home_repository.dart';
import 'features/home/bloc/home_event.dart';
import 'features/home/product/product_detail_page.dart';
import 'features/home/home_content_page.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/signup_screen.dart';
// Policy pages
import 'features/about/csr_policy_page.dart';
import 'features/about/privacy_policy_page.dart';
import 'features/about/return_refund_policy_page.dart';
import 'features/about/shipping_delivery_policy_page.dart';
import 'features/about/terms_conditions_page.dart';
import 'features/about/faq_page.dart';
import 'features/contact/contact_page.dart';
import 'features/subscription/subscription_page.dart';
import 'features/b2b/b2b_wholesale_page.dart';
import 'features/account/delete_account_page.dart';
import 'features/order/track_order_page.dart';
import 'features/order/bloc/order_bloc.dart';
import 'features/order/order_repository.dart';
import 'features/profile/profile_page.dart';
import 'features/profile/change_password_page.dart';

class AmritBharatiApp extends StatelessWidget {
  const AmritBharatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final homeRepository = MockHomeRepository();
    final authRepository = AuthRepository();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (_) => HomeBloc(repository: homeRepository)..add(LoadHomeEvent()),
        ),
        BlocProvider(create: (_) => AuthBloc(repository: authRepository)),
      ],
      child: MaterialApp(
        title: 'Amrit Bharati',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: '/splash',
        onGenerateRoute: (RouteSettings settings) {
          final args = settings.arguments;

          switch (settings.name) {
            case '/splash':
              return MaterialPageRoute(builder: (_) => const SplashScreen());
            case '/login':
              return MaterialPageRoute(
                builder:
                    (context) => LoginScreen(
                      onNavigateToSignup: () {
                        Navigator.of(context).pushNamed('/signup');
                      },
                    ),
              );
            case '/signup':
              return MaterialPageRoute(
                builder:
                    (context) => SignupScreen(
                      onNavigateToLogin: () {
                        Navigator.of(context).pushNamed('/login');
                      },
                    ),
              );
            case '/home':
              return MaterialPageRoute(builder: (_) => const HomeScreen());
            case '/product-detail':
              final product = args as Product;
              return MaterialPageRoute(
                builder: (_) => ProductDetailPage(product: product),
              );
            case '/csr':
              return MaterialPageRoute(builder: (_) => const CSRPolicyPage());
            case '/contact':
              return MaterialPageRoute(builder: (_) => const ContactPage());
            case '/subscription':
              return MaterialPageRoute(
                builder: (_) => const SubscriptionPage(),
              );
            case '/b2b':
              return MaterialPageRoute(
                builder: (_) => const B2BWholesalePage(),
              );
            case '/delete-account':
              return MaterialPageRoute(
                builder: (_) => const DeleteAccountPage(),
              );
            case '/track-order':
              return MaterialPageRoute(
                builder:
                    (_) => BlocProvider(
                      create: (_) => OrderBloc(repository: OrderRepository()),
                      child: const TrackOrderPage(),
                    ),
              );
            case '/profile':
              return MaterialPageRoute(builder: (_) => const ProfilePage());
            case '/change-password':
              return MaterialPageRoute(
                builder: (_) => const ChangePasswordPage(),
              );
            case '/privacy':
              return MaterialPageRoute(
                builder: (_) => const PrivacyPolicyPage(),
              );
            case '/return':
              return MaterialPageRoute(
                builder: (_) => const ReturnRefundPolicyPage(),
              );
            case '/shipping':
              return MaterialPageRoute(
                builder: (_) => const ShippingDeliveryPolicyPage(),
              );
            case '/terms':
              return MaterialPageRoute(
                builder: (_) => const TermsConditionsPage(),
              );
            case '/faq':
              return MaterialPageRoute(builder: (_) => const FAQPage());
            default:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
          }
        },
      ),
    );
  }
}
