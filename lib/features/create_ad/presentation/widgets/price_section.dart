import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/create_ad/domain/entities/create_ad_entity.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';

class PriceSection extends StatelessWidget {
  final CreateAdEntity ad;

  const PriceSection({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    final bool hasPrice = ad.price.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Цена', style: AppTextStyles.body),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.gray, width: 1.5),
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
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 16,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Договорная',
                    hintStyle: AppTextStyles.registrationInput,

                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 6,
                    ),
                  ),
                ),
              ),

              SvgPicture.asset(
                'assets/icons/som.svg',
                width: 10,
                height: 14,
                fit: BoxFit.contain,
                colorFilter: ColorFilter.mode(
                  hasPrice ? Colors.black : AppColors.mediumGrey,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
