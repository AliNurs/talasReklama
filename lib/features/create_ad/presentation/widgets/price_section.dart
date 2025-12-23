import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/create_ad/domain/entities/create_ad_entity.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';

class PriceSection extends StatelessWidget {
  final CreateAdEntity ad;

  const PriceSection({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Цена', style: AppTextStyles.body),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey, width: 1.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  enabled: !ad.isNegotiable,
                  onChanged: (v) =>
                      context.read<CreateAdCubit>().updatePrice(v),
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 14,
                    height: 1.0,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Договорная',
                    hintStyle: const TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.0,
                    ),
                    suffixText: ' ₸',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 6,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Image.asset(
                'assets/icons/som.png',
                width: 12,
                height: 12,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
