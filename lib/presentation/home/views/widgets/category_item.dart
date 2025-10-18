import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    this.isSelected = false,
    required this.categoryData,
  });
  final bool isSelected;
  final CategoryEntity categoryData;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: REdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.colorScheme.onError.withValues(alpha: 0.05)
            : theme.colorScheme.secondary,
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(
          color: isSelected
              ? theme.colorScheme.primaryFixed.withValues(alpha: 0.1)
              : theme.colorScheme.onSecondary.withValues(alpha: 0.1),
        ),
      ),
      child: Text(
        categoryData.name,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: isSelected
              ? theme.colorScheme.onError
              : theme.colorScheme.onSecondaryFixed.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}
