import 'package:flutter/material.dart';

class CustomProfileOptionCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color? textColor;

  const CustomProfileOptionCard({
    super.key,
    required this.title,
    required this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final color = textColor ?? Theme.of(context).colorScheme.onSurface;

    return Material(
      color: surfaceColor,
      borderRadius: BorderRadius.circular(18),
      elevation: 1,
      shadowColor: Colors.black.withOpacity(0.04),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: double.infinity,
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Icon(Icons.arrow_forward_ios_sharp, size: 16, color: color),
            ],
          ),
        ),
      ),
    );
  }
}
