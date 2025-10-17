import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/profile/views/widgets/contact_us.dart';
import 'package:otex_app/presentation/profile/views/widgets/packages_list.dart';
import 'package:otex_app/presentation/profile/views_model/profile_cubit.dart';
import 'package:otex_app/presentation/profile/views_model/profile_state.dart';
import 'package:otex_app/utils/loaders/loaders.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocListener<ProfileCubit, ProfileState>(
        listenWhen: (previous, current) => current.packagesStatus.isFailure,
        listener: (context, state) {
          if (state.packagesStatus.isFailure) {
            Loaders.showErrorMessage(
              message: state.packagesStatus.error?.message ?? "",
              context: context,
            );
          }
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: RPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const RSizedBox(height: 12),
                    Text(
                      AppText.chooseSuitablePackage,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const RSizedBox(height: 20),
                  ],
                ),
              ),
            ),
            const PackagesList(),
            const ContactUs(),
          ],
        ),
      ),
    );
  }
}
