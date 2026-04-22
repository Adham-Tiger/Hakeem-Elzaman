import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'controllers/home_cubit.dart';
import 'services/gemini_service.dart';
import 'services/local_storage_service.dart';
import 'views/main_view.dart';

class HakeemElzamanApp extends StatelessWidget {
  const HakeemElzamanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit(GeminiService(), LocalStorageService()),
        ),
      ],
      child: MaterialApp(
        title: 'حكيم الزمان',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5E34)),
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
        home: const MainView(),
      ),
    );
  }
}
