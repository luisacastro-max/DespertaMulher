/*
Nome: CreateMaterialApp()
Descrição: Cria o objeto MaterialApp com as rotas e suas respectivas classes
Autor: Silvano Malfatti
Data: 13/06/2026
 */

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../Screens/quiz/quiz_page.dart';
import '../Screens/login/login_page.dart';
import '../Screens/photo/photo_page.dart';
import '../Screens/profile/profile_page.dart';
import '../Screens/registration/register_page.dart';
import '../Screens/result/result_page.dart';
import 'app_routes.dart';

const Color appPrimary = Color(0xFF9C2D5A);
const Color appSecondary = Color(0xFF6B2D5C);
const Color appBackground = Color(0xFFFBF4F6);

Widget createMaterialApp() {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: appBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: appPrimary,
        primary: appPrimary,
        secondary: appSecondary,
        background: appBackground,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: appPrimary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 4,
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: MaterialStatePropertyAll(appPrimary),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
    initialRoute: AppRoutes.quizPage,
    routes: {
      AppRoutes.loginPage: (_) => LoginPage(),
      AppRoutes.profilePage: (_) => ProfilePage(),
      AppRoutes.registerPage: (_) => RegisterPage(),
      AppRoutes.photoPage: (_) => SelectPhotoPage(),
      AppRoutes.quizPage: (_) => const QuizPage(),
      AppRoutes.resultPage: (_) => const ResultPage(),
    },
  );
}
