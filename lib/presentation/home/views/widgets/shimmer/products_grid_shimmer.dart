import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/utils/common_widgets/shimmer_effect.dart';

class ProductsGridShimmer extends StatelessWidget {
  const ProductsGridShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.r,
        mainAxisSpacing: 12.r,
        childAspectRatio: 1 / 2.22,
      ),
      itemBuilder: (_, __) =>
          ShimmerEffect(width: 150.w, height: 360.h, radius: 4.r),
      itemCount: 12,
    );
  }
}
