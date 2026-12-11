import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Categories/Products.dart';
import 'package:inventory_system/modules/ProductPage/AddCategory.dart';
import 'package:inventory_system/modules/ProductPage/AddProduct.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/modules/ProductPage/AddCategory.dart';
import 'package:inventory_system/modules/ProductPage/AddProduct.dart';


class Addscreen extends StatelessWidget {
  const Addscreen({super.key});



  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);

    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        cubit.ChangeIndexScreen(0);
                      },
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: cubit.indexAddScreen == 0
                              ? const Color(0xFF2563EB)
                              : cubit.isDark
                              ? const Color(0xFF1E140F)
                              : const Color(0xFFFDF9F4),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: cubit.isDark
                                ? const Color(0xFF36261D)
                                : const Color(0xFFE6D8C8),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'Add Category',
                            style: TextStyle(
                              color: cubit.indexAddScreen == 0
                                  ? Colors.white
                                  : cubit.isDark
                                  ? const Color(0xFFF5ECE3)
                                  : const Color(0xFF2A1C14),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        cubit.ChangeIndexScreen(1);
                      },
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: cubit.indexAddScreen == 1
                              ? const Color(0xFF2563EB)
                              : cubit.isDark
                              ? const Color(0xFF1E140F)
                              : const Color(0xFFFDF9F4),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: cubit.isDark
                                ? const Color(0xFF36261D)
                                : const Color(0xFFE6D8C8),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'Add Product',
                            style: TextStyle(
                              color: cubit.indexAddScreen == 1
                                  ? Colors.white
                                  : cubit.isDark
                                  ? const Color(0xFFF5ECE3)
                                  : const Color(0xFF2A1C14),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ConditionalBuilder(
                condition: cubit.indexAddScreen == 0,
                builder: (context) => Center(child: Addcategory()),
                fallback: (context) => Center(child:  AddProduct()),
              ),
            ],
          ),
        );
      },
    );
  }
}