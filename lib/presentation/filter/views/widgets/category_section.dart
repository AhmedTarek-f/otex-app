import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otex_app/core/constants/app_icons.dart';
import 'package:otex_app/core/constants/app_text.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              AppText.category,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSecondary.withValues(alpha: 0.5),
              ),
            ),
          ),
          const RSizedBox(height: 12),
          Row(
            children: [
              RPadding(
                padding: const EdgeInsets.all(8),
                child: SvgPicture.asset(AppIcons.givingHand),
              ),
              const RSizedBox(width: 8),
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        AppText.realEstate,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSecondaryFixed,
                        ),
                      ),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        AppText.villasForSale,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSecondary.withValues(
                            alpha: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    AppText.change,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.primaryFixed,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const RSizedBox(height: 8),
        ],
      ),
    );
  }
}
