import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:otex_app/presentation/filter/views_model/filter_intent.dart';
import 'package:otex_app/presentation/filter/views_model/filter_state.dart';

@injectable
class FilterCubit extends Cubit<FilterState> {
  FilterCubit() : super(const FilterState());

  void doIntent({required FilterIntent intent}) {
    switch (intent) {
      case ChangeTypeIntent():
        _changeSelectedType(type: intent.selectedType);
        break;
      case ChangeRoomNumberIntent():
        _changeSelectedRoomNumber(room: intent.selectedRoomNumber);
        break;
      case ChangePaymentMethodIntent():
        _changeSelectedPaymentMethod(
          paymentMethod: intent.selectedPaymentMethod,
        );
        break;
      case ChangePropertyConditionIntent():
        _changeSelectedPropertyCondition(
          propertyCondition: intent.selectedPropertyCondition,
        );
        break;
    }
  }

  void _changeSelectedType({required String type}) {
    emit(state.copyWith(selectedType: type));
  }

  void _changeSelectedRoomNumber({required String room}) {
    emit(state.copyWith(selectedNumberOfRooms: room));
  }

  void _changeSelectedPaymentMethod({required String paymentMethod}) {
    emit(state.copyWith(selectedPaymentMethod: paymentMethod));
  }

  void _changeSelectedPropertyCondition({required String propertyCondition}) {
    emit(state.copyWith(selectedPropertyCondition: propertyCondition));
  }
}
