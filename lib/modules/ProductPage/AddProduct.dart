import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/modules/QrScreen/QrScannerScreen.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class AddProduct extends StatelessWidget {
  const AddProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final cubit = AppCubit.get(context);

    final productNameController = TextEditingController();
    final productQrController = TextEditingController();
    final productStockController = TextEditingController();
    final productPriceController = TextEditingController();

    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final categoryNames = cubit.allCategories
            .map((cat) => cat.categorieName.trim())
            .where((name) => name.isNotEmpty)
            .toSet()
            .toList();

        final String? trimmedSelected = cubit.selectedCategoryName?.trim();
        final String? selectedValue =
        (trimmedSelected != null && categoryNames.contains(trimmedSelected))
            ? trimmedSelected
            : null;

        return SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  key: ValueKey<String?>(selectedValue),
                  value: selectedValue,
                  decoration: InputDecoration(
                    labelText: 'Select Category',
                    prefixIcon: const Icon(Icons.category_outlined),
                    filled: true,
                    fillColor: cubit.isDark
                        ? const Color(0xFF1E140F)
                        : const Color(0xFFFDF9F4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: categoryNames.map((String name) {
                    return DropdownMenuItem<String>(
                      value: name,
                      child: Text(name),
                    );
                  }).toList(),
                  onChanged: (String? value) {
                    cubit.changeSelectedCategory(value);
                  },
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a category';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CreateTextFormField(
                  cubit,
                  productNameController,
                  TextInputAction.next,
                      (String value) {},
                      (String value) {},
                  'Enter Product Name',
                  Icons.production_quantity_limits,
                  null,
                      (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Product Name must not be empty';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CreateTextFormField(
                  cubit,
                  productQrController,
                  TextInputAction.next,
                      (String value) {},
                      (String value) {},
                  'Enter QR',
                  Icons.qr_code,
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
                        productQrController.text = scannedCode;
                      }
                    },
                    icon: const Icon(Icons.qr_code_scanner_outlined),
                  ),
                      (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Product QR must not be empty';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CreateTextFormField(
                  cubit,
                  productStockController,
                  TextInputAction.next,
                      (String value) {},
                      (String value) {},
                  'Enter Quantity',
                  Icons.production_quantity_limits,
                  null,
                      (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Product Quantity must not be empty';
                    }
                    final qty = int.tryParse(value.trim());
                    if (qty == null || qty <= 0) {
                      return 'Enter a valid quantity greater than 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CreateTextFormField(
                  cubit,
                  productPriceController,
                  TextInputAction.done,
                      (String value) {},
                      (String value) {},
                  'Enter Price',
                  Icons.production_quantity_limits,
                  null,
                      (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Product Price must not be empty';
                    }
                    final price = double.tryParse(value.trim());
                    if (price == null || price <= 0) {
                      return 'Enter a valid price greater than 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CreateAddButton(
                  48,
                      () async {

                    if (formKey.currentState!.validate()) {
                      final productName = productNameController.text.trim();
                      final productQr = productQrController.text.trim();
                      final productStock = productStockController.text.trim();
                      final productPrice = productPriceController.text.trim();

                      await cubit.AddProduct(
                        product_name: productName,
                        qr: productQr,
                        stock: int.parse(productStock),
                        price: double.parse(productPrice),
                        category_name: selectedValue ?? '',
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Product Added Successfully',
                          ),
                        ),
                      );

                      cubit.updateDashboardStats();

                      productNameController.clear();
                      productQrController.clear();
                      productStockController.clear();
                      productPriceController.clear();
                      cubit.changeSelectedCategory(null);
                      FocusManager.instance.primaryFocus?.unfocus();
                    }
                  },
                  'Add Product',
                  22.0,
                  double.infinity,
                  Icons.add,
                    Color(0xFF2563EB)
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}