import 'package:flutter/material.dart';

import '../utils/app_constants.dart';
import '../utils/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/screen_scaffold.dart';
import 'login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      seed: 1,
      body: Column(
        children: [
          const SizedBox(height: 14),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.woodDark, width: 3),
              boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 8, offset: Offset(0, 3))],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(21),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(AppConstants.appName, style: AppText.heading(52, color: AppColors.orange)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.parchment,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.woodLight, width: 2.5),
            ),
            child: Text(AppConstants.subtitle, textAlign: TextAlign.center, style: AppText.heading(15)),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 10),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.woodDark, width: 3),
                    boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 8, offset: Offset(0, 3))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(21),
                    child: AspectRatio(
                      aspectRatio: 512 / 288,
                      child: Image.asset(
                        'assets/images/kids.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Center(child: Text('📚🧒👧', style: TextStyle(fontSize: 64))),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: SizedBox(
              width: 240,
              child: RoundedButton(
                label: 'START',
                icon: Icons.play_arrow_rounded,
                kind: BtnKind.yellow,
                fontSize: 28,
                onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LoginScreen())),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
