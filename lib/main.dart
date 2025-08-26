import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'domain/app_routes.dart';
import 'domain/app_themes.dart';
import 'domain/cubits/themecubit.dart';
import 'domain/cubits/themestates.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
      ],
      child: MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Notes',
          theme: state is LightThemeStates ? AppThemes.lightTheme : AppThemes.darkTheme,
          routes: AppRoutes.getRoutes(),
          initialRoute: AppRoutes.splash_page,
        );
      },
    );
  }
}
