import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Categories/Products.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class Cardscreen extends StatelessWidget {
  const Cardscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppCubit cubit = AppCubit.get(context);

    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final bool isDark = cubit.isDark;
        final Color textColor =
        isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
        final Color mutedTextColor =
        isDark ? const Color(0xFFB8A394) : const Color(0xFF7A685B);
        final Color cardBorderColor =
        isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);

        final Map<Products, int> groupedItems = {};
        double totalAmount = 0.0;

        for (final product in cubit.cartProducts) {
          groupedItems[product] = (groupedItems[product] ?? 0) + 1;
          totalAmount += product.price;
        }

        final List<MapEntry<Products, int>> entries = groupedItems.entries.toList();

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Cart',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${entries.length} item${entries.length == 1 ? '' : 's'} selected',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: mutedTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: cubit.cartCount == 0
                        ? null
                        : () {
                      cubit.clearCart();
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.delete_outline,
                            size: 20,
                            color: cubit.cartCount == 0
                                ? mutedTextColor
                                : Colors.red,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Clear',
                            style: TextStyle(
                              color: cubit.cartCount == 0
                                  ? mutedTextColor
                                  : Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: entries.isEmpty
                    ? Center(
                  child: Text(
                    'Your cart is empty',
                    style: TextStyle(
                      fontSize: 16,
                      color: mutedTextColor,
                    ),
                  ),
                )
                    : ListView.separated(
                  itemCount: entries.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final Products product = entries[index].key;
                    final int quantity = entries[index].value;

                    return CreateListView2(
                      context: context,
                      isDark: isDark,
                      name: product.product_name,
                      Price: product.price,
                      num: quantity,
                      maxNum: product.stock,
                      onDecrement: () {
                        cubit.removeFromCart(quantity: 1, product: product);
                      },
                      onIncrement: () {
                        cubit.addToCart(quantity: 1, product: product);
                      },
                    );
                  },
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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Total items',
                            style: TextStyle(
                              fontSize: 15,
                              color: mutedTextColor,
                            ),
                          ),
                        ),
                        Text(
                          '${cubit.cartCount}',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Total Amount',
                            style: TextStyle(
                              color: textColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          '${totalAmount.toStringAsFixed(2)} EGP',
                          style: const TextStyle(
                            color: Color(0xFF2563EB),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    CreateAddButton(
                      48.0,
                      entries.isEmpty
                          ? null
                          : () async {
                        await cubit.AddInvoice(
                          totalPrice: totalAmount,
                          createat: DateTime.now(),
                          product: cubit.cartProducts,
                        );
                        cubit.updateDashboardStats();
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Sale completed and invoice saved.',
                            ),
                          ),
                        );
                      },
                      'Complete Sale',
                      18.0,
                      double.infinity,
                      Icons.check_circle,
                      Color(0xFF2563EB),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}