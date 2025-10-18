import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/core/router/route_names.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: FittedBox(
            alignment: AlignmentDirectional.centerStart,
            fit: BoxFit.scaleDown,
            child: Text(
              AppText.exploreOffers,
              style: theme.textTheme.labelLarge,
            ),
          ),
        ),
        const RSizedBox(width: 12),
        Flexible(
          child: GestureDetector(
            onTap: () => Navigator.of(context).pushNamed(RouteNames.filter),
            child: Row(
              children: [
                Expanded(
                  child: FittedBox(
                    alignment: AlignmentDirectional.centerEnd,
                    fit: BoxFit.scaleDown,
                    child: Text(
                      AppText.all,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSecondary.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const RSizedBox(width: 4),
                Icon(
                  Icons.arrow_forward,
                  size: 24.sp,
                  color: theme.colorScheme.onSecondary.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
