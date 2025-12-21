import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;

  final IconData? icon;
  final String? imagePath;
  final double iconSize;
  final double imageSize;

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
    this.imagePath,
    this.iconSize = 16,
    this.imageSize = 16,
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
          if (imagePath != null) ...[
            if (icon != null) const SizedBox(width: 6),
            Image.asset(
              imagePath!,
              width: imageSize,
              height: imageSize,
              color: foregroundColor,
            ),
          ],
          if (icon != null || imagePath != null) const SizedBox(width: 8),

          Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:
                (textStyle ??
                        const TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ))
                    .copyWith(color: foregroundColor),
          ),
        ],
      ),
    );
  }
}
