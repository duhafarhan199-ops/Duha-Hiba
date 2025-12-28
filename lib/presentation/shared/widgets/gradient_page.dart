import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthGradientLayout extends StatelessWidget {
  final Widget child;
  final String logoAsset;

  /// نسبة الجزء البنفسجي من الشاشة
  final double topFraction;

  const AuthGradientLayout({
    super.key,
    required this.child,
    this.logoAsset = 'assets/images/logo.svg',
    this.topFraction = 0.46,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final topH = (size.height * topFraction).clamp(240.0, 520.0);
    final bottomH = size.height - topH;

    // حجم اللوجو
    final logoSize = (size.width * 0.34).clamp(150.0, 220.0);

    return Scaffold(
      body: Stack(
        children: [
          // الخلفية التدرجية
          Container(
            height: size.height,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFA787FF), Color(0xFF4F1ED8)],
              ),
            ),
          ),

          // اللوح الأبيض تحت (Hero عشان حركة الانتقال)
          Align(
            alignment: Alignment.bottomCenter,
            child: Hero(
              tag: 'auth_panel',
              child: Material(
                color: Colors.transparent,
                child: Container(
                  height: bottomH,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(40),
                    ),
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: topH,
                  child: Center(
                    child: SvgPicture.asset(
                      logoAsset,
                      width: logoSize,
                      height: logoSize,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // محتوى اللوح الأبيض
                SizedBox(
                  height: bottomH,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        child: child,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
