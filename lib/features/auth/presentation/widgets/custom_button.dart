import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';

import '../../../basket/presentation/pages/basket_page.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback? onPressed;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    required this.foregroundColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
          elevation: isLoading ? 0 : null,
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const AppLoader()
            // const SizedBox(
            //     height: 24,
            //     width: 24,
            //     child: CircularProgressIndicator(
            //       color: Colors.white,
            //       strokeWidth: 3,
            //     ),
            //   )
            : Text(text, style: AppTextStyles.button),
      ),
    );
  }
}
