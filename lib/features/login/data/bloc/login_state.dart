part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {
  @override
  List<Object> get props => [];
}

class LoginSuccess extends LoginState {
  final AppBaseResponse appBaseResponse;
   LoginSuccess({required this.appBaseResponse});
  @override
  List<Object> get props => [appBaseResponse];
}

class LoginError extends LoginState {
  final String error;
   LoginError({required this.error});
  @override
  List<Object> get props => [error];
}
