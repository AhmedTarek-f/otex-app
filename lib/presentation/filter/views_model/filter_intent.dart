sealed class FilterIntent {
  const FilterIntent();
}

final class ChangeTypeIntent extends FilterIntent {
  final String selectedType;
  const ChangeTypeIntent({required this.selectedType});
}

final class ChangeRoomNumberIntent extends FilterIntent {
  final String selectedRoomNumber;
  const ChangeRoomNumberIntent({required this.selectedRoomNumber});
}

final class ChangePaymentMethodIntent extends FilterIntent {
  final String selectedPaymentMethod;
  const ChangePaymentMethodIntent({required this.selectedPaymentMethod});
}

final class ChangePropertyConditionIntent extends FilterIntent {
  final String selectedPropertyCondition;
  const ChangePropertyConditionIntent({
    required this.selectedPropertyCondition,
  });
}
