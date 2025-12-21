import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/core.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_cubit.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';

class FilterDiolog extends StatelessWidget {
  const FilterDiolog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state is! SearchFilterOpen) return const SizedBox();

        final cats = state.categories;
        final count = state.selectedCount;

        final allSelected = cats.every((c) => c.isSelected);

        return Container(
          width: MediaQuery.of(context).size.width * 0.9,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 10),

                width: double.infinity,

                child: Text(
                  'Категории',
                  textAlign: TextAlign.left,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Theme(
                    data: Theme.of(context).copyWith(
                      checkboxTheme: CheckboxThemeData(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        side: WidgetStateBorderSide.resolveWith((states) {
                          if (states.contains(WidgetState.selected)) {
                            return BorderSide(
                              color: AppColors.primary,
                              width: 1.5,
                            );
                          }
                          return BorderSide(color: Colors.black, width: 1.5);
                        }),
                      ),
                    ),
                    child: Transform.scale(
                      scale: 1.2,
                      child: Checkbox(
                        value: allSelected,
                        checkColor: allSelected
                            ? AppColors.primary
                            : Colors.black,
                        fillColor: WidgetStateProperty.resolveWith<Color?>((
                          states,
                        ) {
                          if (states.contains(WidgetState.selected)) {
                            return Colors.white;
                          }
                          return Colors.transparent;
                        }),
                        onChanged: (value) {
                          final newValue = value ?? false;
                          if (newValue) {
                            final allChecked = cats
                                .map((c) => c.copyWith(isSelected: true))
                                .toList();
                            context.read<SearchCubit>().emit(
                              SearchFilterOpen(allChecked, cats.length),
                            );
                          } else {
                            final allUnchecked = cats
                                .map((c) => c.copyWith(isSelected: false))
                                .toList();
                            context.read<SearchCubit>().emit(
                              SearchFilterOpen(allUnchecked, 0),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Выбрать все',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              ...cats.map(
                (c) => Container(
                  padding: const EdgeInsets.only(left: 5),
                  color: Colors.transparent,
                  child: CheckboxListTile(
                    title: Text(
                      c.name,
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                    value: c.isSelected,
                    side: WidgetStateBorderSide.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return BorderSide(color: AppColors.primary, width: 1.5);
                      }
                      return BorderSide(color: Colors.black, width: 1.5);
                    }),
                    checkColor: c.isSelected ? AppColors.primary : Colors.black,
                    fillColor: WidgetStateProperty.resolveWith<Color?>((
                      Set<WidgetState> states,
                    ) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.white;
                      }
                      return Colors.transparent;
                    }),
                    onChanged: (_) =>
                        context.read<SearchCubit>().toggleCategory(c.name),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(
                      horizontal: VisualDensity.minimumDensity,
                      vertical: VisualDensity.minimumDensity,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: CustomElevatedButton(
                  text: 'Поиск ($count)',
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  minimumSize: const Size(double.infinity, 50),
                  borderRadius: 50,
                  textStyle: const TextStyle(fontSize: 16),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
