import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'controllers/auth_cubit.dart';
import 'controllers/auth_state.dart';
import 'controllers/home_cubit.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'services/gemini_service.dart';
import 'services/local_storage_service.dart';
import 'views/login_view.dart';
import 'views/main_view.dart';

class HakeemElzamanApp extends StatelessWidget {
  const HakeemElzamanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider(create: (context) => AuthService())],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthCubit(context.read<AuthService>()),
          ),
          BlocProvider(
            create: (context) => HomeCubit(
              GeminiService(),
              LocalStorageService(),
              FirestoreService(),
              context.read<AuthService>(),
            ),
          ),
        ],
        child: MaterialApp(
          title: 'حكيم الزمان',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF8B5E34),
            ),
            useMaterial3: true,
          ),
          // Set localization to Arabic (RTL)
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('ar', 'AE'), // Arabic
          ],
          locale: const Locale('ar', 'AE'),
          home: BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              if (state is Authenticated) {
                return const MainView();
              } else {
                return const LoginView();
              }
            },
          ),
        ),
      ),
    );
  }
}
