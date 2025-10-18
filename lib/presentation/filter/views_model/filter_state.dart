import 'package:equatable/equatable.dart';
import 'package:otex_app/core/constants/app_text.dart';

final class FilterState extends Equatable {
  final List<String> types = const [
    AppText.all,
    AppText.twinHouse,
    AppText.detachedVilla,
    AppText.townHouse,
  ];
  final List<String> numberOfRooms = const [
    AppText.fourRooms,
    AppText.fiveRoomsPlus,
    AppText.all,
    AppText.twoRooms,
    AppText.threeRooms,
  ];
  final List<String> paymentMethod = const [
    AppText.any,
    AppText.installment,
    AppText.cash,
  ];
  final List<String> propertyCondition = const [
    AppText.any,
    AppText.ready,
    AppText.underConstruction,
  ];
  final String selectedType;
  final String selectedNumberOfRooms;
  final String selectedPropertyCondition;
  final String selectedPaymentMethod;
  const FilterState({
    this.selectedType = AppText.all,
    this.selectedNumberOfRooms = AppText.fiveRoomsPlus,
    this.selectedPaymentMethod = AppText.cash,
    this.selectedPropertyCondition = AppText.ready,
  });

  FilterState copyWith({
    String? selectedType,
    String? selectedNumberOfRooms,
    String? selectedPropertyCondition,
    String? selectedPaymentMethod,
  }) {
    return FilterState(
      selectedType: selectedType ?? this.selectedType,
      selectedNumberOfRooms:
          selectedNumberOfRooms ?? this.selectedNumberOfRooms,
      selectedPropertyCondition:
          selectedPropertyCondition ?? this.selectedPropertyCondition,
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
    );
  }

  @override
  List<Object?> get props => [
    types,
    numberOfRooms,
    propertyCondition,
    paymentMethod,
    selectedType,
    selectedNumberOfRooms,
    selectedPropertyCondition,
    selectedPaymentMethod,
  ];
}
