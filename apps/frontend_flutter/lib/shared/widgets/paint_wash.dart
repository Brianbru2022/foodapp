import 'package:flutter/material.dart';

class PaintWash extends StatelessWidget {
  const PaintWash({
    super.key,
    required this.child,
    this.base = const Color(0xFFFFFCF6),
    this.tint = const Color(0xFF2C6E63),
    this.padding = EdgeInsets.zero,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.borderColor,
  });

  final Widget child;
  final Color base;
  final Color tint;
  final EdgeInsets padding;
  final BorderRadius borderRadius;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: Border.all(
          color: borderColor ?? tint.withValues(alpha: 0.10),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            base,
            Color.alphaBlend(tint.withValues(alpha: 0.05), base),
            Color.alphaBlend(tint.withValues(alpha: 0.02), base),
          ],
          stops: const [0.0, 0.45, 1.0],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Stack(
          children: [
            Positioned(
              top: -28,
              right: -22,
              child: _WashBlob(
                width: 150,
                height: 110,
                color: tint.withValues(alpha: 0.10),
              ),
            ),
            Positioned(
              bottom: -20,
              left: -16,
              child: _WashBlob(
                width: 120,
                height: 80,
                color: tint.withValues(alpha: 0.07),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withValues(alpha: 0.18),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}

class _WashBlob extends StatelessWidget {
  const _WashBlob({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}
