import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../global/global_circular_loader.dart';

/// Splash/Auth Screen
/// Checks authentication status and routes to appropriate screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Check auth status when screen loads
    _checkAuthStatus();
  }

  void _checkAuthStatus() {
    context.read<AuthBloc>().add(const CheckAuthStatusEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          if (mounted) {
            Navigator.of(context).pushReplacementNamed('/home');
          }
        } else if (state is AuthInitial) {
          if (mounted) {
            Navigator.of(context).pushReplacementNamed('/login');
          }
        } else if (state is AuthFailure) {
          if (mounted) {
            Navigator.of(context).pushReplacementNamed('/login');
          }
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return const GlobalLoadingScreen(
                logoPath: 'lib/assets/images/logo.jpg',
                backgroundColor: Colors.white,
                loaderColor: Colors.deepOrange,
                showLoader: false, // Only show logo, no circular indicator
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
