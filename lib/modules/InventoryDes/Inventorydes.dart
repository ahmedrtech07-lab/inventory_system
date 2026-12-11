import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Categories/Products.dart';
import 'package:inventory_system/models/Invoice.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class inventoryDes extends StatelessWidget {
  final VoidCallback? onBack;
  final Invoice invoice;

  const inventoryDes({
    super.key,
    required this.onBack,
    required this.invoice,
  });

  int _getProductQtyForInvoice(AppCubit cubit, int? productId) {
    if (productId == null || invoice.invoiceId == null) return 0;

    int qty = 0;
    for (final rel in cubit.allRelationInvoice) {
      if (rel.invoiceId == invoice.invoiceId && rel.productId == productId) {
        qty += rel.quantity;
      }
    }
    return qty;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final AppCubit cubit = AppCubit.get(context);
        final bool isDark = cubit.isDark;

        final Color textColor =
        isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
        final Color mutedTextColor =
        isDark ? const Color(0xFFB8A394) : const Color(0xFF7A685B);
        final Color cardBorderColor =
        isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);

        final int itemsCount = invoice.totalProduct.length;
        int totalPieces = 0;

        for (final product in invoice.totalProduct) {
          final int relQty = _getProductQtyForInvoice(cubit, product.product_id);
          totalPieces += relQty > 0 ? relQty : product.quantity;
        }

        return SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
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
                    'Invoice Details',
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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorderColor),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Items',
                            style: TextStyle(
                              color: mutedTextColor,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$itemsCount',
                            style: TextStyle(
                              color: textColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 34,
                      color: cardBorderColor,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Pieces',
                            style: TextStyle(
                              color: mutedTextColor,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$totalPieces pcs',
                            style: const TextStyle(
                              color: Color(0xFF2563EB),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              invoice.totalProduct.isEmpty
                  ? Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Text(
                    'No products found in this invoice',
                    style: TextStyle(color: textColor, fontSize: 15),
                  ),
                ),
              )
                  : ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: invoice.totalProduct.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final Products product = invoice.totalProduct[index];
                  final int relQty =
                  _getProductQtyForInvoice(cubit, product.product_id);
                  final int displayQty =
                  relQty > 0 ? relQty : product.quantity;

                  return CreateListView3(
                    context: context,
                    isDark: cubit.isDark,
                    name: product.product_name,
                    prand: product.qr,
                    price: product.price.toString(),
                    quantity: displayQty.toString(),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}