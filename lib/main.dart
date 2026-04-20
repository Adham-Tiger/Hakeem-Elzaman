import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/character_cubit.dart';
import 'screens/home_screen.dart';
import 'services/gemini_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CharacterCubit(geminiService: GeminiService()),
        ),
      ],
      child: MaterialApp(
        title: 'Hakeem Elzaman',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          scaffoldBackgroundColor: Colors.grey[100],
          fontFamily: 'Roboto',
        ),
        home: HomeScreen(),
      ),
    );
  }
}
