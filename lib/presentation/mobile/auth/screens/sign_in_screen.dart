import 'package:flutter/material.dart';
import '../../../shared/widgets/gradient_page.dart';
import 'sign_in_form_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthGradientLayout(
      // مثل فيجما: البنفسجي أقل واللوح الأبيض أكبر
      topFraction: 0.34,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'Sign In',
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
            'Sign in to my account',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: Color(0xFF475467),
              height: 1.35,
            ),
          ),
          SizedBox(height: 18),

          // الفورم الحقيقي هنا
          SignInFormScreen(),
        ],
      ),
    );
  }
}
