import 'package:car_store_app/core/constants/my_color.dart';
import 'package:flutter/material.dart';

class CustomDateTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const CustomDateTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dividerColor = Theme.of(context).dividerColor;

    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: dividerColor),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: onSurface,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: subtitle.contains("click")
                ? MyColor.textSecondary
                : MyColor.accentBlue,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Icon(icon, color: MyColor.accentBlue),
        onTap: onTap,
      ),
    );
  }
}
