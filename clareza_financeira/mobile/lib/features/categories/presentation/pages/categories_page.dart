import 'package:clareza_financeira/core/routes/app_routes.dart';
import 'package:clareza_financeira/core/theme/app_colors.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/features/categories/presentation/providers/category_provider.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/error_display.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CategoryProvider>(context, listen: false).fetchCategories();
    });
  }

  void _showDeleteConfirmation(Category category) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar Exclusao'),
        content: Text('Tem certeza que deseja excluir a categoria "${category.name}"?'),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          TextButton(
            child: const Text('Excluir'),
            onPressed: () {
              Provider.of<CategoryProvider>(context, listen: false).deleteCategory(category.id);
              Navigator.of(ctx).pop();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categorias')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBFC), Color(0xFFFFF1F4), Color(0xFFFFFBFC)],
          ),
        ),
        child: Consumer<CategoryProvider>(
          builder: (context, provider, child) {
            if (provider.state == CategoryState.loading && provider.categories.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            if (provider.state == CategoryState.error) {
              return ErrorDisplay(
                message: provider.errorMessage ?? 'Falha ao carregar categorias.',
                onRetry: () => provider.fetchCategories(),
              );
            }
            if (provider.categories.isEmpty) {
              return const Center(child: Text('Nenhuma categoria encontrada.'));
            }

            final categories = provider.categories;
            return RefreshIndicator(
              onRefresh: () => provider.fetchCategories(),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: categories.length,
                itemBuilder: (ctx, index) {
                  final category = categories[index];
                  final isIncome = category.type == CategoryType.income;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: category.colorValue.withOpacity(0.12),
                        child: Icon(category.iconData, color: category.colorValue, size: 20),
                      ),
                      title: Text(
                        category.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: (isIncome ? const Color(0xFF2E7D32) : AppColors.primary).withOpacity(0.10),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            isIncome ? 'Receita' : 'Despesa',
                            style: TextStyle(
                              color: isIncome ? const Color(0xFF2E7D32) : AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: () {
                              Navigator.of(context).pushNamed(AppRoutes.categoryForm, arguments: category);
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete_outline, color: Theme.of(context).colorScheme.error),
                            onPressed: () => _showDeleteConfirmation(category),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.categoryForm);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
