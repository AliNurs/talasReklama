import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';

class SearchEmptyWidget extends StatelessWidget {
  const SearchEmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/searchempty.png', width: 300, height: 300),
          const SizedBox(height: 20),
          Text(
            'По вашему запросу ничего\nне найдено',
            textAlign: TextAlign.center,
            style: AppTextStyles.h2,
          ),
        ],
      ),
    );
  }
}
