import 'package:flutter/material.dart';
import 'package:library_app/colors.dart';
import 'package:library_app/screens/shell_screen.dart';

void main() {
  runApp(const LibraryApp());
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          surface: AppColors.secondary,
          brightness: Brightness.dark
        ),

        scaffoldBackgroundColor: AppColors.secondary,

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.secondary,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            return IconThemeData(
              size: 30,
              color: states.contains(WidgetState.selected) ? AppColors.primary : AppColors.quaternary
            );
          })
        )
      ),
      home: ShellScreen(),
    );
  }
}
