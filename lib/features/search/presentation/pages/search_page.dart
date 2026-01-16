import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/features/basket/presentation/pages/basket_page.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_cubit.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';
import 'package:talas_jarnama/features/search/presentation/widgets/search_empty.dart';
import 'package:talas_jarnama/features/search/presentation/widgets/search_initial.dart';
import 'package:talas_jarnama/features/search/presentation/widgets/search_loaded.dart';
import 'package:talas_jarnama/features/search/presentation/widgets/widgets.dart';
import 'package:talas_jarnama/injection_container.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: BlocProvider(
        create: (_) => sl<SearchCubit>(),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              toolbarHeight: 80,
              backgroundColor: Colors.white,
              elevation: 0,
              title: SearchTextField(),
              centerTitle: true,
              actions: [
                Builder(
                  builder: (appBarContext) {
                    return IconButton(
                      icon: SvgPicture.asset(
                        'assets/icons/filter.svg',
                        width: 24,
                        height: 24,
                      ),
                      onPressed: () {
                        appBarContext.read<SearchCubit>().openFilter();
                        showDialog(
                          context: appBarContext,
                          builder: (modalContext) {
                            return Dialog(
                              backgroundColor: Colors.transparent,
                              insetPadding: const EdgeInsets.all(20),
                              child: BlocProvider.value(
                                value: appBarContext.read<SearchCubit>(),
                                child: SearchCategoryDialog(),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
                const SizedBox(width: 8),
              ],
            ),
            body: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const AppLoader();
                }

                if (state is SearchInitial) {
                  return SearchInitialWidget(recents: state.recentSearches);
                }

                if (state is SearchEmpty) {
                  return SearchEmptyWidget();
                }

                if (state is SearchLoaded) {
                  return SearchLoadedWidget(items: state.items);
                }

                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
  }
}
