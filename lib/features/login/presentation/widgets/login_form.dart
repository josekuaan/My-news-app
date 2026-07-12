import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:newsapp/shared/widgets/app_text_fields.dart';

/// Extracted login form widget containing email and password fields.
///
/// Keeps the login page clean by isolating form layout and validators.
class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    final validateEmail = MultiValidator([
      RequiredValidator(errorText: 'Email is required'),
      EmailValidator(errorText: 'Invalid email address'),
    ]);

    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: ListView(
        children: [
          const SizedBox(height: 20),
          const Text(
            'Login To Account',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: 'SourceSanPro',
              color: Colors.black,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Email Address',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontFamily: 'SourceSanPro',
              color: Colors.black,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          AppTextField(
            controller: emailController,
            hintText: 'E.g name@domain.com',
            validator: validateEmail.call,
          ),
          const SizedBox(height: 20),
          const Text(
            'Password',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontFamily: 'SourceSanPro',
              color: Colors.black,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          AppPassword(
            controller: passwordController,
            hintText: '*******',
            validator:
                RequiredValidator(errorText: 'Password is required').call,
          ),
        ],
      ),
    );
  }
}
