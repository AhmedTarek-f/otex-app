import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otex_app/core/constants/app_text.dart';

class IconTextRow extends StatelessWidget {
  const IconTextRow({
    super.key,
    required this.title,
    required this.icon,
    this.isWithinTime = false,
  });
  final String title;
  final String icon;
  final bool isWithinTime;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RPadding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SvgPicture.asset(
            icon,
            fit: BoxFit.contain,
            width: 24.r,
            height: 24.r,
          ),
          const RSizedBox(width: 8),
          Expanded(
            child: FittedBox(
              alignment: AlignmentDirectional.centerStart,
              fit: BoxFit.scaleDown,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSecondaryFixed,
                    ),
                  ),
                  Visibility(
                    visible: isWithinTime,
                    child: Text(
                      AppText.withinNextHours,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onError,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
