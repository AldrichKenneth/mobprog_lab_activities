import 'package:flutter/material.dart';
import '../constants.dart';

// ===== Enhancement 1: ASSET + NETWORK IMAGE WITH FALLBACK =====
// Pass an asset path ('assets/images/x.jpg') or a URL ('https://...').
// If the value is null/empty, or the image fails to load, [fallback] is shown.
class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? source;
  final double? width, height;
  final BoxFit fit;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final Widget fallbackWidget = fallback ??
        Container(
          width: width,
          height: height,
          color: FB_BACKGROUND,
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_not_supported_outlined,
            color: FB_SECONDARY,
          ),
        );

    final String path = source?.trim() ?? '';
    if (path.isEmpty) return fallbackWidget; // empty value -> fallback

    final bool isNetwork =
        path.startsWith('http://') || path.startsWith('https://');

    if (isNetwork) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => fallbackWidget,
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => fallbackWidget,
    );
  }
}

// Circular profile picture with a person-icon fallback.
class CustomAvatar extends StatelessWidget {
  const CustomAvatar({super.key, required this.source, required this.radius});

  final String? source;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: FB_LIGHT_PRIMARY,
      child: ClipOval(
        child: CustomImage(
          source: source,
          width: radius * 2,
          height: radius * 2,
          fallback: Icon(
            Icons.person,
            color: Colors.white,
            size: radius * 1.25,
          ),
        ),
      ),
    );
  }
}