import 'package:flutter/material.dart';

class SignUpFormScreen extends StatefulWidget {
  const SignUpFormScreen({super.key});

  @override
  State<SignUpFormScreen> createState() => _SignUpFormScreenState();
}

class _SignUpFormScreenState extends State<SignUpFormScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscure1 = true;
  bool _obscure2 = true;
  bool _agree = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passController.dispose();
    _confirmController.dispose();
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

  Widget _label(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF101828).withOpacity(0.85),
        ),
      ),
    );
  }

  InputDecoration _dec({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF98A2B3)),
      prefixIcon: Icon(icon, color: const Color(0xFF7A5AF8)),
      suffixIcon: suffix,
      enabledBorder: _border(),
      focusedBorder: _focusBorder(),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _label('Full Name'),
        const SizedBox(height: 8),
        TextField(
          controller: _nameController,
          decoration: _dec(hint: 'Your name', icon: Icons.person_outline),
        ),

        const SizedBox(height: 14),

        _label('Email'),
        const SizedBox(height: 8),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _dec(hint: 'you@email.com', icon: Icons.email_outlined),
        ),

        const SizedBox(height: 14),

        _label('Password'),
        const SizedBox(height: 8),
        TextField(
          controller: _passController,
          obscureText: _obscure1,
          decoration: _dec(
            hint: 'Create password',
            icon: Icons.lock_outline,
            suffix: IconButton(
              onPressed: () => setState(() => _obscure1 = !_obscure1),
              icon: Icon(
                _obscure1
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: const Color(0xFF7A5AF8),
              ),
            ),
          ),
        ),

        const SizedBox(height: 14),

        _label('Confirm Password'),
        const SizedBox(height: 8),
        TextField(
          controller: _confirmController,
          obscureText: _obscure2,
          decoration: _dec(
            hint: 'Repeat password',
            icon: Icons.lock_outline,
            suffix: IconButton(
              onPressed: () => setState(() => _obscure2 = !_obscure2),
              icon: Icon(
                _obscure2
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: const Color(0xFF7A5AF8),
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            Checkbox(
              value: _agree,
              activeColor: const Color(0xFF7A5AF8),
              onChanged: (v) => setState(() => _agree = v ?? false),
            ),
            const Expanded(
              child: Text(
                'I agree to the Terms & Privacy Policy',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF101828)),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              // TODO: Sign up action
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
                  'Create Account',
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

        const SizedBox(height: 14),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Already have an account? ',
              style: TextStyle(fontSize: 12.5, color: Color(0xFF101828)),
            ),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Text(
                'Sign In',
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
