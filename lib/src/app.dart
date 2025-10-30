import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'routing/routes.dart';
import 'core/theme.dart';
import 'features/onboarding/splash_page.dart';

class StatusProApp extends ConsumerWidget {
  const StatusProApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = AppTheme.light();
    final darkTheme = AppTheme.dark();
    final amoledTheme = AppTheme.amoled();

    return MaterialApp.router(
      title: 'StatusPro - WhatsApp Status Saver',
      theme: theme.copyWith(
        textTheme: GoogleFonts.interTextTheme(theme.textTheme),
      ),
      darkTheme: darkTheme.copyWith(
        textTheme: GoogleFonts.interTextTheme(darkTheme.textTheme),
      ),
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}