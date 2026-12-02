import 'package:flutter/material.dart';

import 'package:momentum/ui/auth/view_models/auth_viewmodel.dart';
import 'package:momentum/ui/auth/widgets/login_card.dart';
import 'package:momentum/ui/auth/widgets/register_card.dart';

class LoginScreen extends StatefulWidget {
  final AuthViewModel viewModel;

  const LoginScreen({
    super.key,
    required this.viewModel,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isRegister = false;

  AuthViewModel get viewModel => widget.viewModel;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.consumeAuthMessage();

      if (viewModel.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(viewModel.errorMessage!),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,

      builder: (context, _) {
        return Scaffold(
          body: Stack(
            children: [
              // Background images
              Positioned.fill(
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height:
                          MediaQuery.of(context).size.height * 0.5,

                      child: Image.asset(
                        'assets/images/login_top.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.topLeft,
                      ),
                    ),

                    Positioned(
                      bottom: -160,
                      left: 0,
                      right: 0,
                      height:
                          MediaQuery.of(context).size.height * 0.5,

                      child: Image.asset(
                        'assets/images/login_bot.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.topLeft,
                      ),
                    ),
                  ],
                ),
              ),

              // Card
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(
                      bottom: 135,
                    ),

                    child: AnimatedSwitcher(
                      duration: const Duration(
                        milliseconds: 250,
                      ),

                      child: isRegister
                          ? RegisterCard(
                              key: const ValueKey("register"),

                              onLoginPressed: () {
                                viewModel.clearError();
                                
                                setState(() {
                                  isRegister = false;
                                });
                              },

                              onRegister: (
                                username,
                                email,
                                password,
                              ) async {
                                await viewModel.register(
                                  username,
                                  email,
                                  password,
                                );
                              },

                              onGoogleRegister: () async {
                                await viewModel.googleLogin();
                              },

                              isLoading:
                                  viewModel.isLoading,

                              errorMessage:
                                  viewModel.errorMessage,
                            )
                          : LoginCard(
                              key: const ValueKey("login"),

                              onRegisterPressed: () {
                                viewModel.clearError();

                                setState(() {
                                  isRegister = true;
                                });
                              },

                              onLogin: (
                                email,
                                password,
                              ) async {
                                await viewModel.login(
                                  email,
                                  password,
                                );
                              },

                              onGoogleLogin: () async {
                                await viewModel.googleLogin();
                              },

                              isLoading:
                                  viewModel.isLoading,

                              errorMessage:
                                  viewModel.errorMessage,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}