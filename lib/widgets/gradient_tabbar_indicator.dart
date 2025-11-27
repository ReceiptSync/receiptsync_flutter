import 'package:flutter/material.dart';

import '../utils/global.dart';

class GradientTabIndicator extends Decoration {
  final double indicatorHeight; // Height of the underline
  final EdgeInsetsGeometry padding; // Padding for the underline
  final LinearGradient gradient; // The gradient colors

  const GradientTabIndicator({
    this.indicatorHeight = 5.0, // Default height of the underline
    this.padding = const EdgeInsets.only(bottom: 2.0), // Space between text and underline
    this.gradient = const LinearGradient(colors: [AppColors.primary, AppColors.secondary], begin: Alignment.bottomLeft, end: Alignment.topRight),
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _GradientPainter(this, onChanged);
  }
}

class _GradientPainter extends BoxPainter {
  final GradientTabIndicator decoration;

  _GradientPainter(this.decoration, VoidCallback? onChanged) : super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);

    final Rect rect = (offset & configuration.size!).deflate(decoration.padding.horizontal);
    final RRect rRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        rect.left,
        rect.bottom - decoration.indicatorHeight, // Position at the bottom
        rect.width,
        decoration.indicatorHeight,
      ),
      const Radius.circular(5.0), // Rounded corners for the underline
    );

    final Paint paint = Paint()..shader = decoration.gradient.createShader(rRect.outerRect);
    canvas.drawRRect(rRect, paint);
  }
}
