import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Categories/Products.dart';
import 'package:inventory_system/modules/ProductDes/ProductDes.dart';
import 'package:inventory_system/modules/QrScreen/QrScannerScreen.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);

    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, states) {
        final bool isValidCategoryIndex = cubit.indexProductsScreen > 0 &&
            cubit.indexProductsScreen <= cubit.allCategories.length;

        List<Products> displayedProducts = isValidCategoryIndex
            ? cubit.allproduct
            .where(
              (item) =>
          item.categories_id ==
              cubit.allCategories[cubit.indexProductsScreen - 1]
                  .categorieId,
        )
            .toList()
            : cubit.allproduct;

        final String query =
        cubit.searchProductsController.text.trim().toLowerCase();

        if (query.isNotEmpty) {
          displayedProducts = displayedProducts
              .where((item) {
            final String name = item.product_name.trim().toLowerCase();
            final String qrCode = (item.qr ?? '').toString().trim().toLowerCase();
            return name.contains(query) || qrCode.contains(query);
          })
              .toList();
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Products',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              CreateTextFormField(
                cubit,
                cubit.searchProductsController,
                TextInputAction.search,
                    (String value) {
                  cubit.searchProducts(value);
                },
                    (String value) {
                  cubit.searchProducts(value);

                },
                'Search product...',
                Icons.search,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (cubit.searchProductsController.text.isNotEmpty)
                      IconButton(
                        onPressed: () {
                          cubit.clearProductSearch();
                        },
                        icon: Icon(
                          Icons.close,
                          size: 20,
                          color: cubit.isDark
                              ? const Color(0xFFB8A394)
                              : const Color(0xFF7A685B),
                        ),
                      ),
                    IconButton(
                      onPressed: () async {
                        final String? scannedCode =
                        await Navigator.push<String>(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const QrScannerScreen(),
                          ),
                        );
                        if (scannedCode != null && scannedCode.isNotEmpty) {
                          cubit.searchProductsController.text = scannedCode;
                          cubit.searchProducts(scannedCode);
                        }
                      },
                      icon: Icon(
                        Icons.qr_code_scanner,
                        color: cubit.isDark
                            ? const Color(0xFFB8A394)
                            : const Color(0xFF7A685B),
                      ),
                    ),
                  ],
                ),
                    (String? value) {},
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: cubit.allCategories.length + 1,
                        separatorBuilder: (context, index) =>
                        const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final bool isAll = index == 0;
                          final String title = isAll
                              ? 'All'
                              : cubit.allCategories[index - 1].categorieName;

                          return GestureDetector(
                            onTap: () {
                              cubit.ChangeIndexProductsScreen(index);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: index == cubit.indexProductsScreen
                                    ? const Color(0xFF2563EB)
                                    : cubit.isDark
                                    ? const Color(0xFF1E140F)
                                    : const Color(0xFFFDF9F4),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: cubit.isDark
                                      ? const Color(0xFF36261D)
                                      : const Color(0xFFE6D8C8),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    color: index == cubit.indexProductsScreen
                                        ? Colors.white
                                        : cubit.isDark
                                        ? const Color(0xFFF5ECE3)
                                        : const Color(0xFF2A1C14),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  CreateAddButton(
                    42,
                        () {
                      cubit.changeIndex(3);
                      cubit.ChangeIndexScreen(0);
                    },
                    'Add Category',
                    18.0,
                    null,
                    Icons.add,
                      Color(0xFF2563EB)
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: displayedProducts.length,
                separatorBuilder: (BuildContext context, int index) =>
                const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final Products item = displayedProducts[index];
                  return CreateListView(
                    context: context,
                    isDark: cubit.isDark,
                    name: item.product_name,
                    prand: item.qr,
                    num: item.stock,
                    price: item.price.toString(),
                    onTap: (){
                      cubit.openProductDetails(item);
                    });
                },
              ),
              const SizedBox(height: 12),
              CreateAddButton(
                46,
                    () {
                  cubit.changeIndex(3);
                  cubit.ChangeIndexScreen(1);
                },
                'Add Product',
                22.0,
                double.infinity,
                Icons.add,
                  Color(0xFF2563EB),
              ),
            ],
          ),
        );
      },
    );
  }
}