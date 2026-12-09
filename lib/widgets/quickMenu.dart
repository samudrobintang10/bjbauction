import 'package:bjbauction/utils/color.dart';
import 'package:flutter/material.dart';

/// Tile kategori: ikon di atas, label di bawah.
class QuickMenu extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const QuickMenu({
    super.key,
    required this.icon,
    required this.text,
    this.color = CustomColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: CustomColors.softShadow,
          ),
          child: Icon(icon, size: 30, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: CustomColors.primaryDark,
          ),
        ),
      ],
    );
  }
}
