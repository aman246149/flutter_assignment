import 'package:assignment/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/onboarding_cubit.dart';
import 'repositories/onboarding_repository.dart';
import 'services/api_client.dart';
import 'screens/experience_selection_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              OnboardingCubit(OnboardingRepository(ApiClient()))
                ..fetchExperiences(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: AppTheme.darkTheme,
        home: const ExperienceSelectionScreen(),
      ),
    );
  }
}
