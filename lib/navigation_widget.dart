import 'package:dating_app/core/app_color.dart';
import 'package:flutter/material.dart';

class NavigationWidget extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;
  const NavigationWidget({
    super.key,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: isActive ? AppColor.secondaryColor : Color(0xff252527),
          borderRadius: isActive
              ? BorderRadius.circular(30)
              : BorderRadius.circular(0),
        ),
        child: Icon(icon, color: isActive ? Colors.white : AppColor.cardText),
      ),
    );
  }
}
