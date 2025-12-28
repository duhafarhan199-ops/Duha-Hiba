import 'package:flutter/material.dart';
import 'sign_up_screen.dart';

class SignInFormScreen extends StatefulWidget {
  const SignInFormScreen({super.key});

  @override
  State<SignInFormScreen> createState() => _SignInFormScreenState();
}

class _SignInFormScreenState extends State<SignInFormScreen> {
  final _idController = TextEditingController();
  final _passController = TextEditingController();

  bool _obscure = true;
  bool _rememberMe = false;

  @override
  void dispose() {
    _idController.dispose();
    _passController.dispose();
    super.dispose();
  }

  OutlineInputBorder _border() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
    );
  }

  OutlineInputBorder _focusBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFF7A5AF8), width: 1.6),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Employee ID
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Employee ID',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF101828).withOpacity(0.85),
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _idController,
          decoration: InputDecoration(
            hintText: 'My Employee ID',
            hintStyle: const TextStyle(color: Color(0xFF98A2B3)),
            prefixIcon: const Icon(
              Icons.badge_outlined,
              color: Color(0xFF7A5AF8),
            ),
            enabledBorder: _border(),
            focusedBorder: _focusBorder(),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
          ),
        ),

        const SizedBox(height: 14),

        // Password
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Password',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF101828).withOpacity(0.85),
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _passController,
          obscureText: _obscure,
          decoration: InputDecoration(
            hintText: 'My Password',
            hintStyle: const TextStyle(color: Color(0xFF98A2B3)),
            prefixIcon: const Icon(
              Icons.lock_outline,
              color: Color(0xFF7A5AF8),
            ),
            suffixIcon: IconButton(
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(
                _obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: const Color(0xFF7A5AF8),
              ),
            ),
            enabledBorder: _border(),
            focusedBorder: _focusBorder(),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
          ),
        ),

        const SizedBox(height: 10),

        // Remember + Forgot
        Row(
          children: [
            Checkbox(
              value: _rememberMe,
              activeColor: const Color(0xFF7A5AF8),
              onChanged: (v) => setState(() => _rememberMe = v ?? false),
            ),
            const Text(
              'Remember Me',
              style: TextStyle(fontSize: 12.5, color: Color(0xFF101828)),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                // TODO: forgot password
              },
              child: const Text(
                'Forgot Password',
                style: TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF7A5AF8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // Sign In main button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              // TODO: sign in action
            },
            style: ElevatedButton.styleFrom(
              shape: const StadiumBorder(),
              padding: EdgeInsets.zero,
              elevation: 0,
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
            ),
            child: Ink(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFA787FF), Color(0xFF4F1ED8)],
                ),
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
              child: const Center(
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 18),

        // OR divider
        Row(
          children: const [
            Expanded(child: Divider(color: Color(0xFFE4E7EC))),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'OR',
                style: TextStyle(fontSize: 12, color: Color(0xFF98A2B3)),
              ),
            ),
            Expanded(child: Divider(color: Color(0xFFE4E7EC))),
          ],
        ),

        const SizedBox(height: 14),

        // Sign in with Email
        SizedBox(
          width: double.infinity,
          height: 46,
          child: OutlinedButton.icon(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              shape: const StadiumBorder(),
              side: const BorderSide(color: Color(0xFF7A5AF8)),
            ),
            icon: const Icon(Icons.email_outlined, color: Color(0xFF7A5AF8)),
            label: const Text(
              'Sign in With Email',
              style: TextStyle(
                color: Color(0xFF7A5AF8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Sign in with Phone
        SizedBox(
          width: double.infinity,
          height: 46,
          child: OutlinedButton.icon(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              shape: const StadiumBorder(),
              side: const BorderSide(color: Color(0xFF7A5AF8)),
            ),
            icon: const Icon(Icons.phone_outlined, color: Color(0xFF7A5AF8)),
            label: const Text(
              'Sign in With Phone',
              style: TextStyle(
                color: Color(0xFF7A5AF8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        const SizedBox(height: 14),

        // Bottom link
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Don't have an account? ",
              style: TextStyle(fontSize: 12.5, color: Color(0xFF101828)),
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 420),
                    pageBuilder: (_, __, ___) => const SignUpScreen(),
                    transitionsBuilder: (_, anim, __, child) {
                      final c = CurvedAnimation(
                        parent: anim,
                        curve: Curves.easeOutCubic,
                      );
                      return FadeTransition(opacity: c, child: child);
                    },
                  ),
                );
              },

              child: const Text(
                'Sign Up Here',
                style: TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF7A5AF8),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
