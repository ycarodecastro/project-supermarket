import 'package:flutter/material.dart';
import 'package:ofertoo/pages/CategoryPage.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class BuildIcons extends StatefulWidget {
  const BuildIcons({super.key});

  @override
  State<BuildIcons> createState() => _BuildIconsState();
}

class _BuildIconsState extends State<BuildIcons> {
  @override
  Widget build(BuildContext context) {
    final categories = [
      CategoryItem(
        icon: PhosphorIcons.cow(),
        label: "Carnes",
        color: Colors.red, // vermelho suave
      ),
      CategoryItem(
        icon: PhosphorIcons.carrot(),
        label: "Vegetais",
        color: Colors.green, // verde suave
      ),
      CategoryItem(
        icon: PhosphorIcons.coffee(),
        label: "Bebidas",
        color: Colors.blue, // azul suave
      ),
      CategoryItem(
        icon: PhosphorIcons.bread(),
        label: "Padaria",
        color: Colors.orange, // laranja suave
      ),
      CategoryItem(
        icon: PhosphorIcons.cake(),
        label: "Sobremesas",
        color: Colors.purple, // roxo suave
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: categories
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: item,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class CategoryItem extends StatefulWidget {
  final PhosphorIconData icon;
  final String label;
  final Color color;

  const CategoryItem({
    required this.icon,
    required this.label,
    required this.color,
    super.key,
  });

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  bool isHovered = false;
  bool isPressed = false;

  double get _scale {
    if (isPressed) return 1.1;
    if (isHovered) return 1.5;
    return 1.0;
  }

  void _handleTap() async {
    setState(() => isPressed = true);
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CategoryPage(categoryName: widget.label),
        ),
      );
    }
    setState(() => isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: _handleTap,
        child: Column(
          children: [
            AnimatedScale(
              scale: _scale,
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              child: Container(
                width: 67,
                height: 71,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withOpacity(0.9),
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
                child: Icon(widget.icon, color: Colors.white, size: 32),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.label,
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
