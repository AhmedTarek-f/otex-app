import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';

class CategoryTypeItem extends StatelessWidget {
  const CategoryTypeItem({super.key, required this.categoryTypeData});
  final CategoryTypeEntity categoryTypeData;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 73.w,
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            color: theme.colorScheme.onSecondary.withValues(alpha: 0.1),
          ),
          child: Center(
            child: Image.asset(
              categoryTypeData.image,
              fit: BoxFit.contain,
              height: categoryTypeData.id != 1 ? 42.h : null,
              alignment: AlignmentDirectional.center,
            ),
          ),
        ),
        const RSizedBox(height: 8),
        Text(
          categoryTypeData.name,
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
