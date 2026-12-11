import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Categories/Products.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class Productdes extends StatelessWidget {
  final Products product;
  final VoidCallback? onBack;

  const Productdes({
    super.key,
    required this.product,
    this.onBack,
  });

  String _resolveCategoryName(AppCubit cubit) {
    final catId = product.categories_id;
    if (catId == null) return 'General';
    for (final cat in cubit.allCategories) {
      if (cat.categorieId == catId) {
        return cat.categorieName;
      }
    }
    return 'Category #$catId';
  }

  Future<void> _handleRemoveProduct(
      BuildContext context,
      AppCubit cubit,
      ) async {
    final int? productId = product.product_id;
    if (productId == null) return;

    await cubit.deleteProduct(productId);
    if (!context.mounted) return;
    cubit.updateDashboardStats();
    onBack?.call();

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('${product.product_name} removed from inventory.'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        final bool isDark = cubit.isDark;

        final Color textColor =
        isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
        final Color mutedTextColor =
        isDark ? const Color(0xFFB8A394) : const Color(0xFF7A685B);
        final Color cardBorderColor =
        isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);
        const Color accentColor = Color(0xFFC68B59);

        final int maxStock = product.stock < 0 ? 0 : product.stock;
        final int safeQty =
        maxStock == 0 ? 0 : cubit.productQuantity.clamp(1, maxStock);
        final double totalPrice = product.price * safeQty;
        final String qrText = (product.qr ?? '').toString().trim();
        final String categoryName = _resolveCategoryName(cubit);

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (onBack != null)
                    IconButton(
                      onPressed: onBack,
                      icon: Icon(Icons.arrow_back, color: textColor),
                      tooltip: 'Back',
                    ),
                  Text(
                    'Product Details',
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorderColor),
                ),
                child: Column(
                  children: [
                    Text(
                      product.product_name,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),
                    if (qrText.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        qrText,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: mutedTextColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorderColor),
                ),
                child: Column(
                  children: [
                    _DetailRow(
                      label: 'Category',
                      value: categoryName,
                      labelColor: mutedTextColor,
                      valueColor: textColor,
                    ),
                    const SizedBox(height: 10),
                    _DetailRow(
                      label: 'Available Stock',
                      value: '$maxStock units',
                      labelColor: mutedTextColor,
                      valueColor:
                      maxStock > 0 ? textColor : Colors.red.shade400,
                    ),
                    const SizedBox(height: 10),
                    _DetailRow(
                      label: 'Unit Price',
                      value: '${product.price.toStringAsFixed(0)} EGP',
                      labelColor: mutedTextColor,
                      valueColor: accentColor,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorderColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quantity',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: safeQty > 1
                              ? () => cubit.decrementProductQuantity()
                              : null,
                          icon: Icon(
                            Icons.remove_circle_outline,
                            color: safeQty > 1 ? textColor : mutedTextColor,
                          ),
                        ),
                        Text(
                          '$safeQty',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: safeQty < maxStock
                              ? () => cubit.incrementProductQuantity(maxStock)
                              : null,
                          icon: Icon(
                            Icons.add_circle_outline,
                            color:
                            safeQty < maxStock ? textColor : mutedTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: maxStock <= 0
                      ? null
                      : () {
                    cubit.addToCart(
                      quantity: safeQty,
                      product: product,
                    );
                    cubit.resetProductQuantity();
                    cubit.updateDashboardStats();
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          behavior: SnackBarBehavior.floating,
                          content: Text(
                            'Added $safeQty × ${product.product_name} to Cart',
                          ),
                        ),
                      );
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: Text(
                    maxStock <= 0
                        ? 'Out of Stock'
                        : 'Add to Cart • ${totalPrice.toStringAsFixed(0)} EGP',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              CreateAddButton(
                50,
                product.product_id == null
                    ? null
                    : () => _handleRemoveProduct(context, cubit),
                'Remove Product',
                16,
                double.infinity,
                Icons.delete_outline,
                Color.fromRGBO(99, 17, 10, 100),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.labelColor,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: labelColor, fontSize: 14)),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}