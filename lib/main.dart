import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/features/login/presentation/pages/login_screen.dart';
import 'package:newsapp/features/news/views/view_news_screen.dart';
import 'package:newsapp/session/session_manager.dart';

import 'features/news/data/bloc/news_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SessionManager().init();
  runApp(

      MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});
  final _sessionManager=SessionManager();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: BlocProvider(create: (_)=>NewsCubit(),
      child:_sessionManager.saveUserVal.isNotEmpty?ViewNewsScreen(): LoginScreen(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
