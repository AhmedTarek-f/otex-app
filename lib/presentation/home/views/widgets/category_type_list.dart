import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/home/views/widgets/category_type_item.dart';
import 'package:otex_app/presentation/home/views/widgets/shimmer/categories_type_list_shimmer.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

class CategoryTypeList extends StatelessWidget {
  const CategoryTypeList({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.categoriesTypeStatus.isSuccess) {
          return (state.categoriesTypeStatus.data?.isNotEmpty ?? false)
              ? RSizedBox(
                  height: 78.h,
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) => CategoryTypeItem(
                      categoryTypeData: state.categoriesTypeStatus.data![index],
                    ),
                    separatorBuilder: (_, __) => const RSizedBox(width: 12),
                    itemCount: state.categoriesTypeStatus.data!.length,
                  ),
                )
              : RSizedBox(
                  height: 78.h,
                  child: Center(
                    child: Text(
                      AppText.emptyCategoriesTypeMessage,
                      style: theme.textTheme.labelLarge,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
        } else {
          return const CategoriesTypeListShimmer();
        }
      },
    );
  }
}
