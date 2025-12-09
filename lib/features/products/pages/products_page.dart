import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/extensions/context_extensions.dart';
import '../cubit/products_cubit.dart';
import '../cubit/products_state.dart';
import 'product_form_page.dart';

/// Page that displays list of products with CRUD operations
class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductsCubit()..loadProducts(),
      child: const _ProductsView(),
    );
  }
}

class _ProductsView extends StatelessWidget {
  const _ProductsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.products),
      ),
      body: BlocConsumer<ProductsCubit, ProductsState>(
        listener: (context, state) {
          final l10n = context.l10n;
          
          if (state is ProductsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is ProductCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.productCreated),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is ProductUpdated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.productUpdated),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is ProductDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.productDeleted),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ProductsLoading ||
              state is ProductCreating ||
              state is ProductUpdating ||
              state is ProductDeleting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProductsLoaded) {
            final products = state.products['products'] as List?;

            if (products == null || products.isEmpty) {
              final l10n = context.l10n;
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.noProducts,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index] as Map<String, dynamic>;
                return _ProductCard(product: product);
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.of(context).push<void>(
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<ProductsCubit>(),
                child: const ProductFormPage(),
              ),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: Text(context.l10n.newProduct),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            Icons.inventory_2,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          product['name'] as String? ?? '',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(product['description'] as String? ?? ''),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '\$${product['price']}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 16),
                Builder(
                  builder: (context) {
                    final l10n = context.l10n;
                    return Text(
                      '${l10n.stock}: ${product['stock']}',
                      style: theme.textTheme.bodySmall,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            final l10n = context.l10n;
            if (value == 'edit') {
              await Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<ProductsCubit>(),
                    child: ProductFormPage(product: product),
                  ),
                ),
              );
            } else if (value == 'delete') {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: Text(l10n.confirm),
                  content: Text(l10n.confirmDelete),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: Text(l10n.cancel),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: Text(l10n.delete),
                    ),
                  ],
                ),
              );

              if (confirmed == true && context.mounted) {
                context.read<ProductsCubit>().deleteProduct(
                      product['id'] as String,
                    );
              }
            }
          },
          itemBuilder: (context) {
            final l10n = context.l10n;
            return [
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    const Icon(Icons.edit),
                    const SizedBox(width: 8),
                    Text(l10n.edit),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    const Icon(Icons.delete),
                    const SizedBox(width: 8),
                    Text(l10n.delete),
                  ],
                ),
              ),
            ];
          },
        ),
      ),
    );
  }
}
