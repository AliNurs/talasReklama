import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class OnboardingItem extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String subDescription;
  final String? highlightWord;
  final Color highlightColor;

  const OnboardingItem({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    this.subDescription = '', this.highlightWord,  this.highlightColor=AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            height: 260,
          ),
          const SizedBox(height: 40),
          _buildTitle(),

          const SizedBox(height: 16),

          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    if (highlightWord == null || !title.contains(highlightWord!)) {
      return Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      );
    }

    final parts = title.split(highlightWord!);

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        children: [
          TextSpan(text: parts[0]),
          TextSpan(
            text: highlightWord,
            style: TextStyle(color: highlightColor),
          ),
          TextSpan(text: parts[1]),
        ],
      ),
    );
  }
}