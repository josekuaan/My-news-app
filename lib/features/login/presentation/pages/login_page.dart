import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/features/login/bloc/login_cubit.dart';
import 'package:newsapp/features/login/presentation/widgets/login_form.dart';
import 'package:newsapp/features/news/presentation/pages/news_page.dart';
import 'package:newsapp/shared/widgets/app_button.dart';
import 'package:newsapp/core/utils/ui_mixin.dart';

/// Entry point for the login flow.
///
/// Manages cubit lifecycle and navigation on successful login.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with UIToolMixin {
  final _formKey = GlobalKey<FormState>();
  final _isLoading = ValueNotifier<bool>(false);
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  late final LoginCubit _loginCubit;

  @override
  void initState() {
    super.initState();
    _loginCubit = LoginCubit();
  }

  @override
  void dispose() {
    _isLoading.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _loginCubit.login({
        'userName': _emailController.text,
        'password': _passwordController.text,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocListener<LoginCubit, LoginState>(
          bloc: _loginCubit,
          listener: (context, state) {
            if (state is LoginLoading) {
              _isLoading.value = true;
            }
            if (state is LoginSuccess) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const NewsPage()),
                (_) => false,
              );
              _isLoading.value = false;
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Expanded(
                  child: LoginForm(
                    formKey: _formKey,
                    emailController: _emailController,
                    passwordController: _passwordController,
                  ),
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: _isLoading,
                  builder: (context, isLoading, _) {
                    return AppButton.blueButton(
                      context,
                      buttonState: isLoading
                          ? AppButtonState.loading
                          : AppButtonState.idle,
                      apply: _submit,
                      name: 'Login',
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
