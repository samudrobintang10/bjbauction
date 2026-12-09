import 'package:bjbauction/utils/color.dart';
import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed;

  const Button({super.key, this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: enabled ? CustomColors.headerGradient : null,
        color: enabled ? null : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(14),
        boxShadow: enabled ? CustomColors.softShadow : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            // Row (bukan Center) agar tinggi tombol mengikuti isi, tidak
            // memenuhi layar saat dipakai di bottomNavigationBar.
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
