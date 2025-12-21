import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final TextStyle? titleStyle;
  final bool centerTitle;

  final bool showBackButton;
  final VoidCallback? onBackPressed;

  final Widget? leading;
  final List<Widget>? actions;

  final Color backgroundColor;
  final Color foregroundColor;
  final double elevation;

  const CustomAppBar({
    super.key,
    this.title,
    this.titleStyle,
    this.centerTitle = true,
    this.showBackButton = false,
    this.onBackPressed,
    this.leading,
    this.actions,
    this.backgroundColor = Colors.white,
    this.foregroundColor = Colors.black,
    this.elevation = 0,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: elevation,
      centerTitle: centerTitle,

      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            )
          : leading,

      title: title != null
          ? Text(
              title!,
              style:
                  titleStyle ??
                  const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
            )
          : null,

      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
