import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/presentation/home/views/widgets/category_list.dart';
import 'package:otex_app/presentation/home/views/widgets/category_type_list.dart';
import 'package:otex_app/presentation/home/views/widgets/free_shipping_row.dart';
import 'package:otex_app/presentation/home/views/widgets/home_app_bar.dart';
import 'package:otex_app/presentation/home/views/widgets/products_sliver_grid.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';
import 'package:otex_app/utils/loaders/loaders.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listenWhen: (previous, current) =>
          current.categoriesStatus.isFailure ||
          current.categoriesTypeStatus.isFailure ||
          current.productsStatus.isFailure,
      listener: (context, state) {
        if (state.categoriesStatus.isFailure) {
          Loaders.showErrorMessage(
            message: state.categoriesStatus.error?.message ?? "",
            context: context,
          );
        } else if (state.categoriesTypeStatus.isFailure) {
          Loaders.showErrorMessage(
            message: state.categoriesTypeStatus.error?.message ?? "",
            context: context,
          );
        } else if (state.productsStatus.isFailure) {
          log(state.productsStatus.error!.message.toString());
          Loaders.showErrorMessage(
            message: state.productsStatus.error?.message ?? "",
            context: context,
          );
        }
      },
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(
            child: RPadding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  RSizedBox(height: 45),
                  HomeAppBar(),
                  RSizedBox(height: 12),
                  CategoryList(),
                  RSizedBox(height: 33),
                  CategoryTypeList(),
                  RSizedBox(height: 33),
                  FreeShippingRow(),
                  RSizedBox(height: 20),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: REdgeInsets.symmetric(horizontal: 16),
            sliver: const ProductsSliverGrid(),
          ),
          const SliverToBoxAdapter(child: RSizedBox(height: 28)),
        ],
      ),
    );
  }
}
