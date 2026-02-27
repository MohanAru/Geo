import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

class BackgroundScaffold extends StatefulWidget {
  final Widget child;
  final Widget? bottomNavigationBar;
  final PreferredSizeWidget? appBar;
  final SystemUiOverlayStyle? overlayStyle;

  const BackgroundScaffold({
    super.key,
    required this.child,
    this.bottomNavigationBar,
    this.appBar,
    this.overlayStyle,
  });

  @override
  State<BackgroundScaffold> createState() => _BackgroundScaffoldState();
}

class _BackgroundScaffoldState extends State<BackgroundScaffold> {
  SystemUiOverlayStyle? _lastAppliedStyle;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _applyOverlayIfNeeded();
  }

  @override
  void didUpdateWidget(covariant BackgroundScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    _applyOverlayIfNeeded();
  }

  void _applyOverlayIfNeeded() {
    final defaultOverlay = const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.transparent,
    );

    final effectiveOverlay = widget.overlayStyle ?? defaultOverlay;

    // ✅ Only apply if changed (avoids repeated rebuild cost)
    if (_lastAppliedStyle != effectiveOverlay) {
      SystemChrome.setSystemUIOverlayStyle(effectiveOverlay);
      _lastAppliedStyle = effectiveOverlay;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// ✅ Background layer
        Positioned.fill(
          child: Container(
            color: Palette.whiteColor,
            child: Opacity(
              opacity: 0.8,
              // Uncomment to use an image background
              // child: Image.asset(
              //   AssetPNGImages.backgroundImage,
              //   fit: BoxFit.cover,
              // ),
            ),
          ),
        ),

        /// ✅ Foreground UI
        AnnotatedRegion<SystemUiOverlayStyle>(
          value:
              widget.overlayStyle ??
              const SystemUiOverlayStyle(
                statusBarColor: Palette.primary,
                statusBarIconBrightness: Brightness.light,
                systemNavigationBarColor: Colors.transparent,
                systemNavigationBarIconBrightness: Brightness.dark,
              ),
          child: Scaffold(
            extendBody: true,
            extendBodyBehindAppBar: widget.appBar == null,
            appBar: widget.appBar,
            backgroundColor: Colors.transparent,
            body: widget.child,
            bottomNavigationBar: widget.bottomNavigationBar,
          ),
        ),
      ],
    );
  }
}
