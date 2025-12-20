import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class ButtonWidget extends StatelessWidget {
  final String iconPath;
  final String text;
  final Color textColor;
  final Color iconColor;
  final Function() onPressed;

  const ButtonWidget({
    super.key,
    required this.iconPath,
    required this.text,
    required this.textColor,
    required this.iconColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        alignment: Alignment.centerLeft,
        minimumSize: Size(double.infinity, 50),
        backgroundColor: Color(0xffF5F5F5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide.none,
        ),
      ),
      icon: Image.asset(iconPath, width: 24, height: 24, color: iconColor),
      label: Text(
        text,
        style: TextStyle(fontSize: 16, fontFamily: 'Nunito', color: textColor),
      ),
    );
  }
}
