import 'package:flutter/material.dart';

/// Global Circular Image Loader Widget
/// Displays an image with a circular loading indicator
class CircularImageLoader extends StatelessWidget {
  final String? imagePath;
  final double radius;
  final Color backgroundColor;
  final Color loaderColor;
  final Widget? errorWidget;
  final bool isAsset;
  final BoxFit fit;
  final Duration animationDuration;

  const CircularImageLoader({
    this.imagePath,
    this.radius = 50,
    this.backgroundColor = const Color(0xFFF5F5F5),
    this.loaderColor = Colors.deepOrange,
    this.errorWidget,
    this.isAsset = true,
    this.fit = BoxFit.cover,
    this.animationDuration = const Duration(milliseconds: 500),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: _buildImageContent(),
    );
  }

  Widget _buildImageContent() {
    if (imagePath == null || imagePath!.isEmpty) {
      return errorWidget ??
          const Icon(Icons.image, size: 40, color: Colors.grey);
    }

    return ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: Image.asset(
          imagePath!,
          fit: fit,
          errorBuilder: (context, error, stackTrace) {
            return errorWidget ??
                const Icon(Icons.image, size: 40, color: Colors.grey);
          },
        ),
      ),
    );
  }
}

/// Global Splash/Loading Screen with Logo
class GlobalLoadingScreen extends StatefulWidget {
  final String logoPath;
  final Color backgroundColor;
  final Color loaderColor;
  final Duration delayDuration;
  final bool showLoader;

  const GlobalLoadingScreen({
    this.logoPath = 'lib/assets/images/logo.jpg',
    this.backgroundColor = Colors.white,
    this.loaderColor = Colors.deepOrange,
    this.delayDuration = const Duration(seconds: 2),
    this.showLoader = true,
    super.key,
  });

  @override
  State<GlobalLoadingScreen> createState() => _GlobalLoadingScreenState();
}

class _GlobalLoadingScreenState extends State<GlobalLoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _rotationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
  }

  void _setupAnimation() {
    // Main entrance animation
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Rotation animation for the logo
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_rotationController);

    _animationController.forward();
    _rotationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo with optional circular progress indicator
                SizedBox(
                  width: 180,
                  height: 180,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Rotating circular progress indicator (optional)
                      if (widget.showLoader)
                        RotationTransition(
                          turns: _rotationAnimation,
                          child: SizedBox(
                            width: 180,
                            height: 180,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                widget.loaderColor,
                              ),
                              strokeWidth: 4,
                            ),
                          ),
                        ),
                      // Static logo in center
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: widget.loaderColor.withOpacity(0.1),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Container(
                            width: 150,
                            height: 150,
                            color: Colors.white,
                            child: Image.asset(
                              widget.logoPath,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[300],
                                  child: const Icon(
                                    Icons.store,
                                    size: 60,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                // Brand name
                Text(
                  'Amrit Bharati',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Pure & Natural',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
