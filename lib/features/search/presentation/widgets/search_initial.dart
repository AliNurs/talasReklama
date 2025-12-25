import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_cubit.dart';

class SearchInitialWidget extends StatelessWidget {
  final List<String> recents;
  const SearchInitialWidget({super.key, required this.recents});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Недавние поиски', style: AppTextStyles.h3),
              if (recents.isNotEmpty)
                TextButton(
                  onPressed: () => context.read<SearchCubit>().clearAllRecent(),
                  child: const Text(
                    'Очистить',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Montserrat',
                      color: AppColors.primary,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: recents.length,
            itemBuilder: (_, i) => ListTile(
              leading: SvgPicture.asset(
                'assets/icons/clock.svg',
                width: 24,
                height: 24,
              ),
              title: Text(recents[i], style: AppTextStyles.body),
              onTap: () =>
                  context.read<SearchCubit>().onSearchChanged(recents[i]),
            ),
          ),
        ),
      ],
    );
  }
}
