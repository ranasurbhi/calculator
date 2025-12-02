import 'package:flutter/material.dart';

class CalcKey extends StatelessWidget {
  final String label;
  final Color? bgColor;
  final Color? textColor;
  final double height;
  final double width;
  final double radius;
  final VoidCallback? onTap;

  const CalcKey({
    super.key,
    required this.label,
    this.bgColor = Colors.grey,
    this.textColor = Colors.white,
    this.height = 80,
    this.width = 80,
    this.radius = 40,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,   // 👈 ab yaha click handle hoga
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
