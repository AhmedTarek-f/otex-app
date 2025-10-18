import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/home/views/widgets/product_item.dart';
import 'package:otex_app/presentation/home/views/widgets/shimmer/products_grid_shimmer.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

class ProductsSliverGrid extends StatelessWidget {
  const ProductsSliverGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.productsStatus.isSuccess) {
          return (state.productsStatus.data?.isNotEmpty ?? false)
              ? SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.r,
                    mainAxisSpacing: 12.r,
                    childAspectRatio: 1 / 2.22,
                  ),
                  itemBuilder: (context, index) => ProductItem(
                    productData: state.productsStatus.data![index],
                  ),
                  itemCount: state.productsStatus.data!.length,
                )
              : SliverToBoxAdapter(
                  child: RSizedBox(
                    height: 200,
                    child: Center(
                      child: Text(
                        AppText.emptyProductsMessage,
                        style: theme.textTheme.labelLarge,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                );
        } else {
          return const ProductsGridShimmer();
        }
      },
    );
  }
}
