import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otex_app/core/di/di.dart';
import 'package:otex_app/presentation/filter/views/widgets/filter_app_bar.dart';
import 'package:otex_app/presentation/filter/views/widgets/filter_view_body.dart';
import 'package:otex_app/presentation/filter/views_model/filter_cubit.dart';

class FilterView extends StatelessWidget {
  const FilterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FilterCubit>(
      create: (context) => getIt.get<FilterCubit>(),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(appBar: FilterAppBar(), body: FilterViewBody()),
      ),
    );
  }
}
