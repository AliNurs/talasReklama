import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_cubit.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField({super.key});

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SearchCubit, SearchState>(
      listener: (context, state) {
        if (state is SearchLoaded) {
          if (_controller.text != state.query) {
            _controller.text = state.query;
            _controller.selection = TextSelection.fromPosition(
              TextPosition(offset: _controller.text.length),
            );
          }
        } else if (state is SearchInitial && state.recentSearches.isEmpty) {
          _controller.clear();
        }
      },
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        autofocus: false,
        cursorColor: AppColors.primary,
        style: AppTextStyles.registrationInput,
        decoration: InputDecoration(
          hintText: 'Поиск',
          hintStyle: AppTextStyles.registrationInput,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.gray, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, child) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (value.text.isNotEmpty)
                    IconButton(
                      icon: const Icon(
                        Icons.clear,
                        color: AppColors.mediumGrey,
                      ),
                      onPressed: () {
                        _controller.clear();
                        context.read<SearchCubit>().onSearchChanged('');
                        _focusNode.unfocus();
                      },
                    ),
                ],
              );
            },
          ),
        ),
        onChanged: (value) {
          context.read<SearchCubit>().onSearchChanged(value);
        },
      ),
    );
  }
}
