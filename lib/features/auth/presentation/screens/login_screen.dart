import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hello_flutter/features/widgets/custom_button.dart';
import 'package:hello_flutter/features/widgets/custom_text_field.dart';
import 'package:hello_flutter/core/theme/app_theme.dart';
import 'package:hello_flutter/core/utils/toast_utils.dart';
import 'package:hello_flutter/features/auth/presentation/bloc/auth_bloc.dart';

class LoginScreen extends StatelessWidget {
  final _emailController = TextEditingController(text: 'test@test.com');
  final _passwordController = TextEditingController(text: '123');

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng nhập')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            ToastUtils.showSuccess('Đăng nhập thành công!');
            context.go('/');
          } else if (state is AuthFailure) {
            ToastUtils.showError(state.message);
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Padding(
            padding: const EdgeInsets.all(AppDimens.paddingMedium),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTextField(
                  controller: _emailController,
                  labelText: 'Email',
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: AppDimens.paddingMedium),
                CustomTextField(
                  controller: _passwordController,
                  labelText: 'Mật khẩu',
                  prefixIcon: Icons.lock,
                  obscureText: true,
                ),
                const SizedBox(height: AppDimens.paddingLarge),
                CustomButton(
                  text: 'ĐĂNG NHẬP',
                  isLoading: isLoading,
                  onPressed: () {
                    context.read<AuthBloc>().add(
                          LoginButtonPressed(
                            email: _emailController.text,
                            password: _passwordController.text,
                          ),
                        );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
