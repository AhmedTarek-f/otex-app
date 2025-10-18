import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_cubit.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_state.dart';

class OtexBottomNavigationViewBody extends StatelessWidget {
  const OtexBottomNavigationViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtexBottomNavigationCubit, OtexBottomNavigationState>(
      builder: (context, state) => state.taps[state.currentIndex],
    );
  }
}
