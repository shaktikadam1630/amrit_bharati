import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class RecaptchaV2Custom extends StatefulWidget {
  final String apiKey;
  final String apiSecret;
  final String pluginURL;
  final RecaptchaV2CustomController controller;
  final ValueChanged<bool>? onVerifiedSuccessfully;
  final ValueChanged<String>? onVerifiedError;
  final ValueChanged<String>? onTokenReceived;
  final EdgeInsetsGeometry? padding;

  const RecaptchaV2Custom({
    super.key,
    required this.apiKey,
    required this.apiSecret,
    required this.controller,
    this.onVerifiedSuccessfully,
    this.onVerifiedError,
    this.onTokenReceived,
    this.padding,
    this.pluginURL = 'https://recaptcha-flutter-plugin.firebaseapp.com/',
  });

  @override
  State<RecaptchaV2Custom> createState() => _RecaptchaV2CustomState();
}

class _RecaptchaV2CustomState extends State<RecaptchaV2Custom>
    with TickerProviderStateMixin {
  late RecaptchaV2CustomController controller;
  late WebViewController webViewController;

  bool isVerified = false;

  void _reload() {
    if (!isVerified) {
      webViewController.clearCache();
      webViewController.reload();
      controller.hide();
    }
  }

  void _onControllerChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _bindController(RecaptchaV2CustomController value) {
    controller = value;
    controller.onReload = _reload;
    controller.addListener(_onControllerChanged);
  }

  @override
  void initState() {
    super.initState();
    _bindController(widget.controller);

    webViewController =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setBackgroundColor(Colors.transparent)
          ..addJavaScriptChannel(
            'RecaptchaFlutterChannel',
            onMessageReceived: (JavaScriptMessage receiver) {
              var token = receiver.message;
              if (token.contains('verify')) {
                token = token.substring(7);
              }

              if (token.trim().isEmpty) {
                isVerified = false;
                widget.onVerifiedSuccessfully?.call(false);
                widget.onVerifiedError?.call(
                  'Captcha token missing. Please try again.',
                );
                return;
              }

              isVerified = true;
              widget.onTokenReceived?.call(token);
              widget.onVerifiedSuccessfully?.call(true);
              controller.hide();
            },
          )
          ..loadRequest(
            Uri.parse('${widget.pluginURL}?api_key=${widget.apiKey}'),
          );
  }

  @override
  void didUpdateWidget(RecaptchaV2Custom oldWidget) {
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      oldWidget.controller.onReload = null;
      _bindController(widget.controller);
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    controller.removeListener(_onControllerChanged);
    controller.onReload = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      curve: Curves.fastOutSlowIn,
      duration: const Duration(milliseconds: 300),
      child: Container(
        padding: widget.padding,
        height: (controller.visible || !isVerified) ? 500 : 90,
        child: WebViewWidget(controller: webViewController),
      ),
    );
  }
}

class RecaptchaV2CustomController extends ChangeNotifier {
  bool isDisposed = false;
  bool _visible = false;

  bool get visible => _visible;
  VoidCallback? onReload;

  void show() {
    _visible = true;
    if (!isDisposed) notifyListeners();
  }

  void hide() {
    _visible = false;
    if (!isDisposed) notifyListeners();
  }

  void reload() {
    if (!isDisposed) onReload?.call();
  }

  @override
  void dispose() {
    isDisposed = true;
    onReload = null;
    super.dispose();
  }
}
