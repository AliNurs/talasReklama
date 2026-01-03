import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ContactButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onTap;

  const ContactButton({super.key, required this.iconPath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SvgPicture.asset(iconPath, width: 20, height: 20),
    );
  }
}
