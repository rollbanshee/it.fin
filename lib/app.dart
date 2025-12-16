import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_fin_cloaca/core/di/get_it.dart';

import 'core/router/go_router.dart';
import 'core/theme/app_assets.dart';
import 'features/presentation/logic/user_manage/app_service_cubit.dart';

class ItFinCloaca extends StatelessWidget {
  const ItFinCloaca({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<UserManageCubit>(),
      child: MaterialApp.router(
        title: 'It Fin Cloaca',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: AppAssets.fontInter,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        routerConfig: router,
      ),
    );
  }
}
