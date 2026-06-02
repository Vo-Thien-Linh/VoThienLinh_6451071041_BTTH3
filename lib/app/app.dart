import 'package:flutter/material.dart';
import 'package:baitap3/app/app_routes.dart';
import 'package:baitap3/Views/section_view.dart';
import 'package:baitap3/Views/profile_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: Colors.indigo);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: colorScheme.surfaceContainerHighest,
      ),
      initialRoute: AppRoutes.profile,
      routes: {AppRoutes.profile: (context) => const ProfilePage()},
      onGenerateRoute: (settings) {
        final values = settings.arguments is Map<String, String>
            ? settings.arguments as Map<String, String>
            : const <String, String>{};

        if (settings.name == AppRoutes.aboutMe) {
          return MaterialPageRoute<String>(
            builder: (context) =>
                AboutMePage(initialValue: settings.arguments as String? ?? ''),
            settings: settings,
          );
        }

        final editPages = <String, Widget>{
          AppRoutes.workExperience: WorkExperiencePage(initialValues: values),
          AppRoutes.education: EducationPage(initialValues: values),
          AppRoutes.skill: SkillPage(initialValues: values),
          AppRoutes.language: LanguagePage(initialValues: values),
          AppRoutes.appreciation: AppreciationPage(initialValues: values),
          AppRoutes.resume: ResumePage(initialValues: values),
        };

        final page = editPages[settings.name];
        if (page != null) {
          return MaterialPageRoute<Map<String, String>>(
            builder: (context) => page,
            settings: settings,
          );
        }

        return null;
      },
      onUnknownRoute: (settings) {
        return MaterialPageRoute<void>(
          builder: (context) => const ProfilePage(),
          settings: settings,
        );
      },
    );
  }
}
