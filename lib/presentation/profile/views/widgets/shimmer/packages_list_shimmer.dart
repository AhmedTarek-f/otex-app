import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/utils/common_widgets/shimmer_effect.dart';

class PackagesListShimmer extends StatelessWidget {
  const PackagesListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        ShimmerEffect(
          width: ScreenUtil().screenWidth,
          height: 104.h,
          radius: 8.r,
        ),
        const RSizedBox(height: 24),
        ShimmerEffect(
          width: ScreenUtil().screenWidth,
          height: 178.h,
          radius: 8.r,
        ),
        const RSizedBox(height: 24),
        ShimmerEffect(
          width: ScreenUtil().screenWidth,
          height: 326.h,
          radius: 8.r,
        ),
        const RSizedBox(height: 24),
        ShimmerEffect(
          width: ScreenUtil().screenWidth,
          height: 326.h,
          radius: 8.r,
        ),
      ]),
    );
  }
}
