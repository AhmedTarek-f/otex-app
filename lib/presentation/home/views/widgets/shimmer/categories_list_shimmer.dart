import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/utils/common_widgets/shimmer_effect.dart';

class CategoriesListShimmer extends StatelessWidget {
  const CategoriesListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RSizedBox(
      height: 41.h,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            border: Border.all(
              color: theme.colorScheme.onSecondary.withValues(alpha: 0.1),
            ),
          ),
          child: ShimmerEffect(width: 90.r, height: 41.r, radius: 4.r),
        ),
        separatorBuilder: (_, __) => const RSizedBox(width: 8),
        itemCount: 12,
      ),
    );
  }
}
