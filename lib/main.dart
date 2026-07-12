import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/core/session/session_manager.dart';
import 'package:newsapp/features/login/presentation/pages/login_page.dart';
import 'package:newsapp/features/news/bloc/news_cubit.dart';
import 'package:newsapp/features/news/presentation/pages/news_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SessionManager().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionManager = SessionManager();
    final bool isLoggedIn = sessionManager.saveUserVal.isNotEmpty;

    return MaterialApp(
      home: BlocProvider(
        create: (_) => NewsCubit(),
        child: isLoggedIn ? const NewsPage() : const LoginPage(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
