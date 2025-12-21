import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_cubit.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';
import 'package:talas_jarnama/features/search/presentation/widgets/widgets.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: SearchTextField(),
          centerTitle: true,
          actions: [
            Builder(
              builder: (appBarContext) {
                return IconButton(
                  icon: Image.asset(
                    'assets/icons/setting.png',
                    width: 24,
                    height: 24,
                    color: AppColors.textSecondary,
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
                            child: FilterDiolog(),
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
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SearchInitial) {
              final recents = state.recentSearches;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Недавние поиски', style: AppTextStyles.nunito16),
                        if (recents.isNotEmpty)
                          TextButton(
                            onPressed: () =>
                                context.read<SearchCubit>().clearAllRecent(),
                            child: const Text(
                              'Очистить',
                              style: TextStyle(color: AppColors.primary),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: recents.length,
                      itemBuilder: (_, i) => ListTile(
                        leading: Image.asset(
                          'assets/icons/clock.jpg',
                          width: 24,
                          height: 24,
                        ),
                        title: Text(recents[i]),
                        /* trailing: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => context
                              .read<SearchCubit>()
                              .clearRecent(recents[i]),
                        ), */
                        onTap: () => context
                            .read<SearchCubit>()
                            .onSearchChanged(recents[i]),
                      ),
                    ),
                  ),
                ],
              );
            }

            if (state is SearchEmpty) {
              return Scaffold(
                backgroundColor: Colors.white,

                appBar: AppBar(
                  leading: IconButton(
                    onPressed: () {
                      context.go('/main_nav_bar');
                    },
                    icon: Icon(Icons.arrow_back_ios, size: 32),
                  ),
                  title: const Text(
                    'Поиск',

                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,

                  backgroundColor: Colors.white,
                  elevation: 0,
                ),

                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/searchempty.jpg',
                        width: 300,
                        height: 300,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'По вашему запросу ничего\nне найдено',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.nunito24,
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is SearchLoaded) {
              return GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.55,
                ),
                itemCount: state.items.length,
                itemBuilder: (_, i) => SearchItemCard(item: state.items[i]),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
