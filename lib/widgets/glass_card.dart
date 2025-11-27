import 'dart:ui';
import 'package:flutter/material.dart';

/// Reusable glassmorphic card.
/// Use `child` to place any content inside (text, icons, buttons).
class GlassCard extends StatelessWidget {
  final double borderRadius;
  final Widget child;
  final EdgeInsets padding;
  final double blurSigma;
  final BoxConstraints? constraints;
  final Gradient? gradient;
  final Color borderColor;
  final double borderWidth;
  final List<BoxShadow>? boxShadow;

  const GlassCard({
    Key? key,
    required this.child,
    this.borderRadius = 16.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
    this.blurSigma = 8.0,
    this.constraints,
    this.gradient,
    this.borderColor = const Color(0x40FFFFFF),
    this.borderWidth = 1.0,
    this.boxShadow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // sensible default gradient if none provided
    final Gradient effectiveGradient = gradient ??
        LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.20),
            Colors.white.withOpacity(0.08),
          ],
        );

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        children: [
          // The blur layer that blurs everything behind this widget
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
            child: Container(
              constraints: constraints,
              decoration: BoxDecoration(
                gradient: effectiveGradient,
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(color: borderColor, width: borderWidth),
                boxShadow: boxShadow ??
                    [
                      // slight drop shadow to lift it off the background
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
              ),
              padding: padding,
              child: child,
            ),
          ),

          // Optional subtle inner highlight along top-left (makes it look glossy)
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.center,
                    colors: [
                      Colors.white.withOpacity(0.06),
                      Colors.white.withOpacity(0.00),
                    ],
                    stops: const [0.0, 0.6],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
