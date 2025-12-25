import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;

  final IconData? icon;
  final String? iconPath;
  final double iconSize;

  final Color backgroundColor;
  final Color foregroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Size? minimumSize;
  final double elevation;
  final TextStyle? textStyle;

  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.iconPath,
    this.iconSize = 16,

    this.backgroundColor = AppColors.primary,
    this.foregroundColor = Colors.white,
    this.borderRadius = 50,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
    this.minimumSize,
    this.elevation = 0,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        padding: padding,
        minimumSize: minimumSize,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: iconSize, color: foregroundColor),
          ],
          if (iconPath != null) ...[
            if (icon != null) const SizedBox(width: 6),
            SvgPicture.asset(
              iconPath!,
              width: iconSize,
              height: iconSize,
              color: foregroundColor,
            ),
          ],
          if (icon != null || iconPath != null) const SizedBox(width: 8),

          Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:
                (textStyle ??
                        const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ))
                    .copyWith(color: foregroundColor),
          ),
        ],
      ),
    );
  }
}
