import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

// class OnboardingItem extends StatelessWidget {
//   final String image;
//   final String title;
//   final String description;
//   final String subDescription;

//   const OnboardingItem({
//     super.key,
//     required this.image,
//     required this.title,
//     required this.description,
//     this.subDescription = '',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(image, height: 260),
//           const SizedBox(height: 40),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
//           ),
//           const SizedBox(height: 16),
//           Text(
//             description,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w400,
//               color: Colors.grey,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class OnboardingItem extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const OnboardingItem({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  List<TextSpan> _buildTitleSpans() {
    const highlightWord = 'Таласа';

    if (!title.contains(highlightWord)) {
      return [TextSpan(text: title)];
    }

    final parts = title.split(highlightWord);

    return [
      TextSpan(text: parts[0]),
      const TextSpan(
        text: highlightWord,
        style: TextStyle(color: AppColors.primary),
      ),
      TextSpan(text: parts[1]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 260),
          const SizedBox(height: 14),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
              children: _buildTitleSpans(),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
