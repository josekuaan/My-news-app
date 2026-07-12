import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:newsapp/features/login/data/models/app_base_response.dart';
import 'package:newsapp/core/session/session_manager.dart';

part 'login_state.dart';

/// Cubit responsible for managing the login flow.
///
/// Encodes user credentials, persists them via [SessionManager],
/// and emits appropriate loading / success / error states.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final SessionManager _sessionManager = SessionManager();

  void login(Map<String, String> user) {
    try {
      final cred = jsonEncode(user);
      _sessionManager.saveUserVal = cred;
      emit(LoginLoading());
      Future.delayed(const Duration(seconds: 2), () {
        emit(LoginSuccess(
          appBaseResponse: const AppBaseResponse(
            message: 'Login Successfully',
            status: true,
          ),
        ));
      });
    } on FormatException catch (e) {
      emit(LoginError(error: 'Invalid data format: ${e.message}'));
    }
  }
}
