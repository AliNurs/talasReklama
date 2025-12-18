import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_cubit.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';
import 'package:talas_jarnama/features/search/presentation/widgets/widgets.dart';
import 'package:talas_jarnama/features/favorite/presentation/widgets/favorite_item_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus(); // Автофокус на поиск
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Поисковая строка с фильтром
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: AppColors.yellow, width: 2),
                        ),
                        child: TextField(
                          controller: _controller,
                          focusNode: _focusNode,
                          onChanged: (value) {
                            context.read<SearchCubit>().search(value);
                          },
                          decoration: InputDecoration(
                            hintText: 'Поиск',
                            hintStyle: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 16,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.grey.shade600,
                              size: 22,
                            ),
                            suffixIcon: _controller.text.isNotEmpty
                                ? IconButton(
                                    icon: Icon(
                                      Icons.clear,
                                      color: Colors.grey.shade600,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      _controller.clear();
                                      context.read<SearchCubit>().search('');
                                    },
                                  )
                                : null,
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Кнопка фильтра
                    GestureDetector(
                      onTap: () {
                        final cubit = context.read<SearchCubit>();
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (bottomSheetContext) => BlocProvider.value(
                            value: cubit,
                            child: BlocBuilder<SearchCubit, SearchState>(
                              builder: (context, state) {
                                List<String> currentFilters = [];
                                if (state is SearchLoaded) {
                                  currentFilters = state.selectedCategories;
                                }
                                return FilterBottomSheet(
                                  initialSelected: currentFilters,
                                  onApply: (selectedCategories) {
                                    cubit.applyFilters(selectedCategories);
                                  },
                                );
                              },
                            ),
                          ),
                        );
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1.5,
                          ),
                        ),
                        child: Icon(
                          Icons.tune,
                          color: Colors.grey.shade700,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Основной контент
              Expanded(
                child: BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, state) {
                    if (state is SearchInitial || state is SearchLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is SearchLoaded) {
                      if (_controller.text.trim().isEmpty) {
                        return RecentSearchesList(
                          recentSearches: state.recentSearches,
                          onSearchTap: (search) {
                            _controller.text = search;
                            context.read<SearchCubit>().search(search);
                          },
                        );
                      }
                      if (state.results.isEmpty) {
                        return const EmptySearchResults();
                      }
                      return GridView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.55,
                            ),
                        itemCount: state.results.length,
                        itemBuilder: (context, index) {
                          final item = state.results[index];
                          return SearchItemCard(item: item, isInCart: false);
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
