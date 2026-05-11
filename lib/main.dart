import 'package:flutter/material.dart';
import 'package:flutter_application_26/bloc/Theme_cubit.dart';
import 'package:flutter_application_26/ui/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, ThemeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            home: HomeScreen(),
          );
        },
      ),
    );
  }
}
