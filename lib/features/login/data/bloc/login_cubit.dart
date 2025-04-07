import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';
import 'package:newsapp/features/common/models/app_base_response.dart';
import 'package:newsapp/session/session_manager.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  final _sessionManager=SessionManager();

  login(Map<String, String> user){
    try {
      var cred=jsonEncode(user);
      _sessionManager.saveUserVal=cred;
      emit(LoginLoading());
      Future.delayed(Duration(seconds: 2), () {
        emit(LoginSuccess(appBaseResponse: AppBaseResponse(message: 'Login Successfully',status: true)));

      });

    } catch (e) {
      emit(LoginError(error:'Login Failed'));
    }
  }
}
