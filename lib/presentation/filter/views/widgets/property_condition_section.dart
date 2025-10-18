import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/filter/views/widgets/selection_item.dart';
import 'package:otex_app/presentation/filter/views_model/filter_cubit.dart';
import 'package:otex_app/presentation/filter/views_model/filter_intent.dart';
import 'package:otex_app/presentation/filter/views_model/filter_state.dart';

class PropertyConditionSection extends StatelessWidget {
  const PropertyConditionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filterCubit = BlocProvider.of<FilterCubit>(context);
    return RPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              AppText.propertyCondition,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSecondary.withValues(alpha: 0.5),
              ),
            ),
          ),
          const RSizedBox(height: 12),
          BlocBuilder<FilterCubit, FilterState>(
            builder: (context, state) => Wrap(
              spacing: 12.r,
              runSpacing: 12.r,
              children: state.propertyCondition
                  .map(
                    (property) => SelectionItem(
                      title: property,
                      isSelected: state.selectedPropertyCondition == property,
                      onTaped: () => filterCubit.doIntent(
                        intent: ChangePropertyConditionIntent(
                          selectedPropertyCondition: property,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const RSizedBox(height: 20),
        ],
      ),
    );
  }
}
