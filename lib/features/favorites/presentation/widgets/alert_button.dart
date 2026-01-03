import 'package:flutter/material.dart';

class AlertButton extends StatelessWidget {
  const AlertButton({
    super.key,
    required this.backColor,
    required this.title,
    required this.textColor,
    required this.onTap,
  });

  final Color backColor;
  final Color textColor;
  final String title;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: backColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      onPressed: onTap,
      child: Text(
        title,
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.w400,
          fontSize: 14,
          color: textColor,
        ),
      ),
    );
  }
}
