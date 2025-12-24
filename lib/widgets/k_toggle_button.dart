import 'package:flutter/material.dart';

class KToggleButton extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;
  final Color activeColor;
  final Color inactiveTextColor;
  final Color activeTextColor;

  const KToggleButton({
    super.key,
    required this.text,
    required this.isActive,
    required this.onTap,
    this.activeColor = const Color.fromARGB(255, 60, 234, 150),
    this.inactiveTextColor = Colors.white70,
    this.activeTextColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? activeColor : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: isActive ? activeTextColor : inactiveTextColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
