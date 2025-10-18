import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectionItem extends StatelessWidget {
  const SelectionItem({
    super.key,
    required this.title,
    this.isSelected = false,
    this.onTaped,
  });
  final String title;
  final bool isSelected;
  final Function()? onTaped;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTaped,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: REdgeInsets.symmetric(horizontal: 8, vertical: 11.5),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.onPrimary.withValues(alpha: 0.05)
              : theme.colorScheme.secondary,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            width: isSelected ? 2.r : 1.r,
            color: isSelected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSecondary.withValues(alpha: 0.1),
          ),
        ),

        child: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isSelected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSecondaryFixed.withValues(alpha: 0.5),
          ),
        ),
      ),
    );
  }
}
