import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/button.dart';
import 'package:flutter/material.dart';

class SurveyFormScreen1 extends StatelessWidget {
  const SurveyFormScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/welcome.png',
                      height: 250,
                      errorBuilder:
                          (context, error, stackTrace) => Container(
                            height: 220,
                            width: 220,
                            decoration: BoxDecoration(
                              color: CustomColors.secondary.withOpacity(0.6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.gavel_rounded,
                              size: 96,
                              color: CustomColors.primary,
                            ),
                          ),
                    ),
                    const SizedBox(height: 40),
                    const Text(
                      'Selamat Datang di LelangKu',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: CustomColors.primaryDark,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Temukan aset lelang pilihanmu dengan mudah.',
                      style: TextStyle(
                        fontSize: 14,
                        color: CustomColors.textMuted,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Button(
                text: 'Lanjutkan',
                onPressed:
                    () => Navigator.of(context).popUntil((r) => r.isFirst),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
