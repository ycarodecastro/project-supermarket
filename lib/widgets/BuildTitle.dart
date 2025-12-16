import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final IconData? icon;
  const SectionTitle({super.key, required this.title, this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(19, 4, 0, 16),
      child: Row(
        children: [
          // Barrinha colorida vertical com gradiente
          Container(
            width: 4,
            height: 22,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1565C0), // Azul principal
                  Color(0xFFFF9800), // Laranja/acento
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Texto do título
          Text(
            (icon != null ? "🔥 " : "") + title,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w900,
              fontSize: 20,
              color: Color(0xFF212121),
            ),
          ),
        ],
      ),
    );
  }
}
