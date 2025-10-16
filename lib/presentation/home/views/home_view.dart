import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otex_app/core/di/di.dart';
import 'package:otex_app/presentation/home/views/widgets/home_view_body.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_intent.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) =>
          getIt.get<HomeCubit>()..doIntent(intent: LoadHomeDataIntent()),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(child: HomeViewBody()),
      ),
    );
  }
}
