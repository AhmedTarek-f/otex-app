import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';
import 'package:otex_app/presentation/profile/views/widgets/package_main_content.dart';
import 'package:otex_app/presentation/profile/views/widgets/package_title_and_price.dart';

class PackageItem extends StatelessWidget {
  const PackageItem({
    super.key,
    required this.packageData,
    required this.isSelected,
    this.onTogglePackage,
  });
  final PackageEntity packageData;
  final bool isSelected;
  final void Function(bool?)? onTogglePackage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: REdgeInsets.only(right: 16, left: 16, top: 16, bottom: 8),
          decoration: BoxDecoration(
            border: Border.all(
              color: theme.colorScheme.onSecondary.withValues(alpha: 0.1),
            ),
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.onSecondary.withValues(alpha: 0.1),
                blurStyle: BlurStyle.outer,
                blurRadius: 4.r,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PackageTitleAndPrice(
                isSelected: isSelected,
                packageData: packageData,
                onTogglePackage: onTogglePackage,
              ),
              Divider(
                height: 12.h,
                thickness: 1,
                color: theme.colorScheme.onSecondary.withValues(alpha: 0.1),
              ),
              const RSizedBox(height: 4),
              PackageMainContent(packageData: packageData),
            ],
          ),
        ),
        Visibility(
          visible: packageData.upperTitle != null,
          child: PositionedDirectional(
            top: -16.r,
            child: CustomPaint(
              painter: _DiamondPainter(
                color: const Color(0xFFFFE0E0),
              ), // light pink background
              child: Container(
                padding: REdgeInsetsDirectional.only(
                  start: 4,
                  end: 16,
                  top: 8,
                  bottom: 8,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.only(
                    topEnd: Radius.circular(4.r),
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    packageData.upperTitle ?? "",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DiamondPainter extends CustomPainter {
  final Color color;

  _DiamondPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.lineTo(10, size.height / 2);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
