import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_cubit.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_state.dart';

class BuildNavItem extends StatelessWidget {
  const BuildNavItem({
    super.key,
    required this.label,
    required this.icon,
    required this.index,
    this.onTap,
  });
  final String label;
  final String icon;
  final int index;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child:
            BlocBuilder<OtexBottomNavigationCubit, OtexBottomNavigationState>(
              builder: (context, state) => Container(
                margin: REdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  border: state.currentIndex == index
                      ? Border(
                          bottom: BorderSide(
                            color: theme.colorScheme.onSecondary,
                            width: 1.r,
                          ),
                        )
                      : null,
                  borderRadius: BorderRadius.circular(5.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      child: SvgPicture.asset(
                        icon,
                        width: 24.r,
                        height: 24.r,
                        fit: BoxFit.contain,
                        colorFilter: ColorFilter.mode(
                          index == 2
                              ? theme.colorScheme.primary
                              : state.currentIndex == index
                              ? theme.colorScheme.onSecondary
                              : theme.colorScheme.onSecondaryFixed.withValues(
                                  alpha: 0.5,
                                ),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: index == 2
                                ? theme.colorScheme.primary
                                : state.currentIndex == index
                                ? theme.colorScheme.onSecondary
                                : theme.colorScheme.onSecondaryFixed.withValues(
                                    alpha: 0.5,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
