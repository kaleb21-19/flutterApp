import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ProShimmerLoader extends StatelessWidget {
  final double height;
  final double width;
  final BorderRadius? borderRadius;

  const ProShimmerLoader({
    super.key,
    this.height = 20,
    this.width = double.infinity,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: borderRadius ?? BorderRadius.circular(12),
        ),
      ),
    );
  }
}
