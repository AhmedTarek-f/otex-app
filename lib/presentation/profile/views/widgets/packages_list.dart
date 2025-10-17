import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/profile/views/widgets/package_item.dart';
import 'package:otex_app/presentation/profile/views/widgets/shimmer/packages_list_shimmer.dart';
import 'package:otex_app/presentation/profile/views_model/profile_cubit.dart';
import 'package:otex_app/presentation/profile/views_model/profile_intent.dart';
import 'package:otex_app/presentation/profile/views_model/profile_state.dart';

class PackagesList extends StatelessWidget {
  const PackagesList({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profileCubit = BlocProvider.of<ProfileCubit>(context);
    return SliverPadding(
      padding: REdgeInsets.symmetric(horizontal: 16),
      sliver: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.packagesStatus.isSuccess) {
            return (state.packagesStatus.data?.isNotEmpty ?? false)
                ? SliverList.separated(
                    itemBuilder: (context, index) => PackageItem(
                      packageData: state.packagesStatus.data![index],
                      isSelected: state.selectedPackages[index],
                      onTogglePackage: (_) => profileCubit.doIntent(
                        intent: TogglePackageIntent(packageId: index),
                      ),
                    ),
                    separatorBuilder: (context, index) =>
                        const RSizedBox(height: 24),
                    itemCount: state.packagesStatus.data!.length,
                  )
                : SliverToBoxAdapter(
                    child: RSizedBox(
                      height: 200.h,
                      child: Center(
                        child: Text(
                          AppText.emptyPackagesMessage,
                          style: theme.textTheme.labelLarge,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
          } else {
            return const PackagesListShimmer();
          }
        },
      ),
    );
  }
}
