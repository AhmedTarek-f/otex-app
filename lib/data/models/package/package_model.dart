import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';

final class PackageModel {
  final int id;
  final String name;
  final String? upperTitle;
  final String price;
  final int advertisementValidityDays;
  final int? moveUpTheListDays;
  final int? installedSanitaryContractorAmount;
  final bool? appearanceInEgypt;
  final bool? featuredAd;
  final bool? installedSanitaryContractorJahra;
  final int? numberOfViews;

  const PackageModel({
    required this.id,
    required this.name,
    this.upperTitle,
    required this.price,
    required this.advertisementValidityDays,
    this.moveUpTheListDays,
    this.installedSanitaryContractorAmount,
    this.appearanceInEgypt,
    this.featuredAd,
    this.installedSanitaryContractorJahra,
    this.numberOfViews,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) {
    return PackageModel(
      id: json[ConstKeys.packageIdColumn] as int,
      name: json[ConstKeys.packageNameColumn] as String,
      upperTitle: json[ConstKeys.packageUpperTitleColumn] as String?,
      price: json[ConstKeys.packagePriceColumn] as String,
      advertisementValidityDays:
          json[ConstKeys.advertisementValidityDaysColumn] as int,
      moveUpTheListDays: json[ConstKeys.moveUpTheListDaysColumn] as int?,
      installedSanitaryContractorAmount:
          json[ConstKeys.installedSanitaryContractorAmountColumn] as int?,
      appearanceInEgypt: (json[ConstKeys.appearanceInEgyptColumn] as int?) == 1,
      featuredAd: (json[ConstKeys.featuredAdColumn] as int?) == 1,
      installedSanitaryContractorJahra:
          (json[ConstKeys.installedSanitaryContractorJahraColumn] as int?) == 1,
      numberOfViews: json[ConstKeys.numberOfViewsColumn] as int?,
    );
  }

  PackageEntity toPackageEntity() {
    return PackageEntity(
      id: id,
      name: name,
      upperTitle: upperTitle,
      price: price,
      advertisementValidityDays: advertisementValidityDays,
      moveUpTheListDays: moveUpTheListDays,
      installedSanitaryContractorAmount: installedSanitaryContractorAmount,
      appearanceInEgypt: appearanceInEgypt,
      featuredAd: featuredAd,
      installedSanitaryContractorJahra: installedSanitaryContractorJahra,
      numberOfViews: numberOfViews,
    );
  }
}
