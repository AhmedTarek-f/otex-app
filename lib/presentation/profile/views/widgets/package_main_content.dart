import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_icons.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';
import 'package:otex_app/presentation/profile/views/widgets/icon_text_row.dart';

class PackageMainContent extends StatelessWidget {
  const PackageMainContent({super.key, required this.packageData});
  final PackageEntity packageData;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              IconTextRow(
                title:
                    "${AppText.advertisementValidity} ${packageData.advertisementValidityDays} ${AppText.day}",
                icon: AppIcons.clock,
              ),
              Visibility(
                visible: packageData.moveUpTheListDays != null,
                child: IconTextRow(
                  title:
                      "${AppText.moveUpTheList} ${packageData.moveUpTheListDays?.toString()} ${AppText.day}",
                  icon: AppIcons.rocket,
                ),
              ),
              Visibility(
                visible: packageData.installedSanitaryContractorAmount != null,
                child: const IconTextRow(
                  title: AppText.installedSanitaryContractor,
                  icon: AppIcons.keep,
                  isWithinTime: true,
                ),
              ),
              Visibility(
                visible: packageData.appearanceInEgypt == true,
                child: const IconTextRow(
                  title: AppText.appearanceInEgypt,
                  icon: AppIcons.globe,
                ),
              ),
              Visibility(
                visible: packageData.featuredAd == true,
                child: const IconTextRow(
                  title: AppText.featuredAd,
                  icon: AppIcons.premium,
                ),
              ),
              Visibility(
                visible: packageData.installedSanitaryContractorJahra == true,
                child: const IconTextRow(
                  title: AppText.installedSanitaryContractorInJahra,
                  icon: AppIcons.keep,
                ),
              ),
              Visibility(
                visible:
                    packageData.installedSanitaryContractorAmount != null &&
                    packageData.installedSanitaryContractorAmount! > 1,
                child: const IconTextRow(
                  title: AppText.installedSanitaryContractor,
                  icon: AppIcons.keep,
                  isWithinTime: true,
                ),
              ),
            ],
          ),
        ),
        Visibility(
          visible: packageData.numberOfViews != null,
          child: Expanded(
            child: Column(
              children: [
                Container(
                  alignment: AlignmentDirectional.center,
                  padding: REdgeInsets.only(top: 16),
                  height: 42.h,
                  width: ScreenUtil().screenWidth,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withValues(
                      alpha: 0.05,
                    ), // fill color
                    border: Border(
                      top: BorderSide(
                        color: theme.colorScheme.onSurface,
                        width: 1.r,
                      ),
                      left: BorderSide(
                        color: theme.colorScheme.onSurface,
                        width: 1.r,
                      ),
                      right: BorderSide(
                        color: theme.colorScheme.onSurface,
                        width: 1.r,
                      ),
                    ),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(35.r),
                    ),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      packageData.numberOfViews?.toString() ?? "",
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const RSizedBox(height: 4),
                Text(
                  AppText.doubleTheViews,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    decoration: TextDecoration.underline,
                    color: theme.colorScheme.onSecondaryFixed,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
