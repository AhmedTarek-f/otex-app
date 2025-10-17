import 'package:equatable/equatable.dart';

final class PackageEntity extends Equatable {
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

  const PackageEntity({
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

  @override
  List<Object?> get props => [
    id,
    name,
    upperTitle,
    price,
    advertisementValidityDays,
    moveUpTheListDays,
    installedSanitaryContractorAmount,
    appearanceInEgypt,
    featuredAd,
    installedSanitaryContractorJahra,
    numberOfViews,
  ];
}
