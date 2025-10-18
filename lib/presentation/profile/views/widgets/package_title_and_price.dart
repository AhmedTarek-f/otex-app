import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';

class PackageTitleAndPrice extends StatelessWidget {
  const PackageTitleAndPrice({
    super.key,
    required this.packageData,
    required this.isSelected,
    this.onTogglePackage,
  });
  final PackageEntity packageData;
  final bool isSelected;
  final void Function(bool?)? onTogglePackage;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Checkbox(
                value: isSelected,
                onChanged: onTogglePackage,
                activeColor: theme.colorScheme.primaryFixed,
                checkColor: theme.colorScheme.secondary,
                visualDensity: VisualDensity.compact,
                side: BorderSide(
                  color: theme.colorScheme.onSecondaryFixed,
                  width: 2,
                ),
              ),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    packageData.name,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: isSelected
                          ? theme.colorScheme.primaryFixed
                          : theme.colorScheme.onSecondaryFixed,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Flexible(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    packageData.price,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onError,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Inter",
                      decoration: TextDecoration.underline,
                      height: 2.r,
                      decorationColor: theme.colorScheme.onError,
                      decorationThickness: 2.r,
                    ),
                  ),
                ),
              ),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "ج",
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onError,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    ".م",
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onError,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Inter",
                      decoration: TextDecoration.underline,
                      height: 2.r,
                      decorationColor: theme.colorScheme.onError,
                      decorationThickness: 2.r,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
