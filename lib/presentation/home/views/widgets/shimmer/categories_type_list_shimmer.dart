import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/utils/common_widgets/shimmer_effect.dart';

class CategoriesTypeListShimmer extends StatelessWidget {
  const CategoriesTypeListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return RSizedBox(
      height: 78.h,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) =>
            ShimmerEffect(width: 78.r, height: 78.r, radius: 4.r),
        separatorBuilder: (_, __) => const RSizedBox(width: 12),
        itemCount: 12,
      ),
    );
  }
}
