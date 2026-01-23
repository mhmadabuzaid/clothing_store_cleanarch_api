import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/product_provider.dart';

class CategorySelector extends ConsumerWidget {
  const CategorySelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesState = ref.watch(categoriesProvider);
    final selectedId = ref.watch(selectedCategoryProvider);

    return SizedBox(
      height: 50,
      child: categoriesState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => const SizedBox(), // Hide on error
        data: (categories) {
          // Add "All" option to the beginning of the list
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length + 1, // +1 for "All"
            itemBuilder: (context, index) {
              // Logic to handle "All" vs real categories
              final isAllOption = index == 0;
              final category = isAllOption ? null : categories[index - 1];
              final isSelected = isAllOption
                  ? selectedId == null
                  : selectedId == category!.id;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FilterChip(
                  label: Text(isAllOption ? "All" : category!.name),
                  selected: isSelected,
                  onSelected: (bool selected) {
                    // Update the provider. This triggers the Product List to refresh!
                    ref.read(selectedCategoryProvider.notifier).state =
                        isAllOption ? null : category!.id;
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
