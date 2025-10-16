import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/home/views/widgets/category_item.dart';
import 'package:otex_app/presentation/home/views/widgets/shimmer/categories_list_shimmer.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.categoriesStatus.isSuccess) {
          return (state.categoriesStatus.data?.isNotEmpty ?? false)
              ? RSizedBox(
                  height: 41.h,
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) => CategoryItem(
                      categoryData: state.categoriesStatus.data![index],
                      isSelected: index == 0,
                    ),
                    separatorBuilder: (_, __) => const RSizedBox(width: 8),
                    itemCount: state.categoriesStatus.data!.length,
                  ),
                )
              : RSizedBox(
                  height: 41.h,
                  child: Center(
                    child: Text(
                      AppText.emptyCategoriesMessage,
                      style: theme.textTheme.labelLarge,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
        } else {
          return const CategoriesListShimmer();
        }
      },
    );
  }
}
