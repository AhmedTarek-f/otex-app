import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otex_app/core/di/di.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views/widgets/otex_bottom_navigation_bar.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views/widgets/otex_bottom_navigation_view_body.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views_model/otex_bottom_navigation_cubit.dart';

class OtexBottomNavigationView extends StatelessWidget {
  const OtexBottomNavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OtexBottomNavigationCubit>(
      create: (context) => getIt.get<OtexBottomNavigationCubit>(),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          bottomNavigationBar: OtexBottomNavigationBar(),
          body: OtexBottomNavigationViewBody(),
        ),
      ),
    );
  }
}
