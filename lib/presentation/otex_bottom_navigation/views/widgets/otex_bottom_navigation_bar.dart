import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_icons.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/core/router/route_names.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views/widgets/build_nav_item.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_cubit.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_intent.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_state.dart';

class OtexBottomNavigationBar extends StatelessWidget {
  const OtexBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final otexBottomNavCubit = BlocProvider.of<OtexBottomNavigationCubit>(
      context,
    );
    return BlocBuilder<OtexBottomNavigationCubit, OtexBottomNavigationState>(
      builder: (context, state) => Container(
        padding: REdgeInsets.symmetric(horizontal: 11.5, vertical: 8),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.onSecondary.withValues(alpha: 0.1),
              blurStyle: BlurStyle.outer,
              blurRadius: 5.r,
            ),
          ],
        ),
        child: Row(
          children: [
            BuildNavItem(
              label: AppText.home,
              icon: AppIcons.home,
              index: 0,
              onTap: () => otexBottomNavCubit.doIntent(
                intent: const ChangeIndexIntent(index: 0),
              ),
            ),
            BuildNavItem(
              label: AppText.chat,
              icon: AppIcons.chat,
              index: 1,
              onTap: () => otexBottomNavCubit.doIntent(
                intent: const ChangeIndexIntent(index: 1),
              ),
            ),
            const BuildNavItem(
              label: AppText.addAdvertisement,
              icon: AppIcons.addBox,
              index: 2,
            ),
            BuildNavItem(
              label: AppText.myAdvertisements,
              icon: AppIcons.dataset,
              index: 3,
              onTap: () => otexBottomNavCubit.doIntent(
                intent: const ChangeIndexIntent(index: 3),
              ),
            ),
            BuildNavItem(
              label: AppText.myProfile,
              icon: AppIcons.accountCircle,
              index: 4,
              onTap: () => Navigator.of(context).pushNamed(RouteNames.profile),
            ),
          ],
        ),
      ),
    );
  }
}
