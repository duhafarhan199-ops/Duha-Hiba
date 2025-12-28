import 'package:flutter/material.dart';
import '../../../shared/widgets/gradient_page.dart';
import 'sign_up_form_screen.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthGradientLayout(
      // مثل Sign In: اللوح الأبيض أكبر
      topFraction: 0.34,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'Sign Up',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF101828),
              height: 1.25,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Create your account',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: Color(0xFF475467),
              height: 1.35,
            ),
          ),
          SizedBox(height: 18),

          SignUpFormScreen(),
        ],
      ),
    );
  }
}
