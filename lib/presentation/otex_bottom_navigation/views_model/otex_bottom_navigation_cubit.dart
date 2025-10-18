import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_intent.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_state.dart';

@injectable
class OtexBottomNavigationCubit extends Cubit<OtexBottomNavigationState> {
  OtexBottomNavigationCubit() : super(const OtexBottomNavigationState());

  void doIntent({required OtexBottomNavigationIntent intent}) {
    switch (intent) {
      case ChangeIndexIntent():
        _changeIndex(index: intent.index);
        break;
    }
  }

  void _changeIndex({required int index}) {
    emit(state.copyWith(currentIndex: index));
  }
}
