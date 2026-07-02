import 'package:flutter/material.dart';
import 'package:task/Screen/Home/home_main.dart';
import 'package:task/api_data.dart';
import 'package:task/api_service.dart';

import '../../widget/login_background.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool rememberMe = false;
  bool obscurePassword = true;
  bool isLoading = false;

  final orgCodeController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    orgCodeController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> loginApi() async {
    if (rememberMe == false) {
      showMessage('Please select remember me');
      return;
    }

    if (orgCodeController.text.isEmpty ||
        usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      showMessage('Please enter login details');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final data = await loginUser(
        orgCode: orgCodeController.text,
        username: usernameController.text,
        password: passwordController.text,
      );
      final message = data['message'] ?? 'Something went wrong';

      if (!mounted) return;

      if (data['statuscode'] == '1') {
        userId = data['userid'] ?? '';
        orgId = data['orgid'] ?? '';
        accessToken = data['access_token'] ?? '';
        refreshToken = data['refresh_token'] ?? '';
        await saveLoginData();

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeMain()),
        );
      } else {
        showMessage(message);
      }
    } catch (e) {
      if (!mounted) return;
      showMessage('Login failed');
    }

    if (!mounted) return;
    setState(() {
      isLoading = false;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          const BlurBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  const SizedBox(height: 180),

                  const Center(
                    child: FittedBox(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.business,
                            color: Color(0xFF006CFF),
                            size: 54,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "MetaBill",
                            style: TextStyle(
                              color: Color(0xFF00A2FF),
                              fontSize: 38,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 58),

                  _LabelText("Organization Code"),
                  const SizedBox(height: 10),
                  _InputField(
                    hint: "Enter Organization Code",
                    controller: orgCodeController,
                  ),

                  const SizedBox(height: 32),

                  _LabelText("Username"),
                  const SizedBox(height: 10),
                  _InputField(
                    hint: "Enter Username",
                    controller: usernameController,
                  ),

                  const SizedBox(height: 32),

                  _LabelText("Password"),
                  const SizedBox(height: 10),
                  _InputField(
                    hint: "Enter Password",
                    controller: passwordController,
                    obscureText: obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            rememberMe = !rememberMe;
                          });
                        },
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            color: rememberMe
                                ? const Color(0xFF006CFF)
                                : Colors.transparent,
                          ),
                          child: rememberMe
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 18,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "remember me",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Forgot password?",
                          style: TextStyle(
                            color: Color(0xFF006CFF),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),

                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Forgot your ORGCODE?",
                      style: TextStyle(
                        color: Color(0xFF006CFF),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 34),

                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : loginApi,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF006CFF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Sign In",
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "or Sign up",
                      style: TextStyle(
                        color: Color(0xFF006CFF),
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabelText extends StatelessWidget {
  final String text;

  const _LabelText(this.text);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 19,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? suffixIcon;

  const _InputField({
    required this.hint,
    this.controller,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.white, fontSize: 17),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF777777),
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.black,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF4A4A4A), width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF006CFF), width: 2),
        ),
      ),
    );
  }
}

// class _BlurBackground extends StatelessWidget {
//   const _BlurBackground();
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Container(color: Colors.black),
//         Positioned(
//           top: -80,
//           right: -120,
//           child: _GlowCircle(size: 360),
//         ),
//         Positioned(
//           bottom: -80,
//           left: -110,
//           child: _GlowCircle(size: 260),
//         ),
//         Positioned(
//           bottom: 120,
//           right: -80,
//           child: _GlowCircle(size: 230),
//         ),
//       ],
//     );
//   }
// }
//
// class _GlowCircle extends StatelessWidget {
//   final double size;
//
//   const _GlowCircle({required this.size});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: const BoxDecoration(
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(
//             color: Color(0xFF006CFF),
//             blurRadius: 130,
//             spreadRadius: 35,
//           ),
//         ],
//       ),
//     );
//   }
// }
