import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otex_app/core/constants/app_icons.dart';
import 'package:otex_app/core/constants/app_images.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.productData});
  final ProductEntity productData;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: theme.colorScheme.onSecondaryFixed.withValues(alpha: 0.1),
        ),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            alignment: AlignmentDirectional.center,
            height: 215.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSecondary.withValues(alpha: 0.05),
            ),
            child: Image.asset(productData.image),
          ),
          const RSizedBox(height: 8),
          RPadding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        productData.name,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSecondaryFixed,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    SvgPicture.asset(AppIcons.offer, fit: BoxFit.contain),
                  ],
                ),
                const RSizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            flex: 3,
                            child: Text(
                              "${productData.offerPrice}جم/",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Text(
                              productData.price,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontFamily: "Inter",
                                color: theme.colorScheme.onSecondary.withValues(
                                  alpha: 0.4,
                                ),
                                decoration: TextDecoration.lineThrough,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SvgPicture.asset(AppIcons.favorite, fit: BoxFit.contain),
                  ],
                ),
                const RSizedBox(height: 8),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.fire,
                      fit: BoxFit.contain,
                      width: 12.r,
                      height: 12.r,
                    ),
                    const RSizedBox(width: 4),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          "${AppText.sold} ${productData.soldUnits.toString()}k+",
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSecondaryFixed
                                .withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const RSizedBox(height: 31),
                Padding(
                  padding: REdgeInsetsDirectional.only(start: 16, end: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              padding: REdgeInsets.all(5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: theme.colorScheme.primary.withValues(
                                  alpha: 0.1,
                                ),
                              ),
                              child: SvgPicture.asset(
                                AppIcons.corporate,
                                width: 16.r,
                                height: 16.r,
                                fit: BoxFit.contain,
                              ),
                            ),
                            PositionedDirectional(
                              top: 0,
                              start: -6.r,
                              child: Container(
                                padding: REdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: theme.colorScheme.primary,
                                ),
                                child: SvgPicture.asset(
                                  AppIcons.check,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: REdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: theme.colorScheme.onSecondary.withValues(
                                  alpha: 0.1,
                                ),
                              ),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: SvgPicture.asset(
                              AppIcons.shoppingCart,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const RSizedBox(width: 12),
                          Image.asset(
                            AppImages.tal3tMostafaLogo,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
