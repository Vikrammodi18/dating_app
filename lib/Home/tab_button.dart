import 'package:dating_app/core/app_color.dart';
import 'package:flutter/material.dart';

class TabButton extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;

  const TabButton({
    super.key,
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: isActive
              ? AppColor.primaryColor
              : AppColor.terniaryColor,
          foregroundColor: isActive ? Colors.white : Colors.black,
        ),
        onPressed: onTap,
        child: Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
