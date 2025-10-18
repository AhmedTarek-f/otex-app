import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otex_app/core/di/di.dart';
import 'package:otex_app/presentation/profile/views/widgets/profile_app_bar.dart';
import 'package:otex_app/presentation/profile/views/widgets/profile_bottom_nav.dart';
import 'package:otex_app/presentation/profile/views/widgets/profile_view_body.dart';
import 'package:otex_app/presentation/profile/views_model/profile_cubit.dart';
import 'package:otex_app/presentation/profile/views_model/profile_intent.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileCubit>(
      create: (context) =>
          getIt.get<ProfileCubit>()
            ..doIntent(intent: const LoadProfileDataIntent()),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: ProfileAppBar(),
          body: ProfileViewBody(),
          bottomNavigationBar: ProfileBottomNav(),
        ),
      ),
    );
  }
}
