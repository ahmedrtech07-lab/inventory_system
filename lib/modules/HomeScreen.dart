import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Categories/Products.dart';
import 'package:inventory_system/models/des.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  static const int _lowStockThreshold = 5;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        final bool isDark = cubit.isDark;

        final List<Products> allProducts = cubit.allproduct;
        final List<Products> lowStockProducts =
        cubit.getLowStockProducts(threshold: _lowStockThreshold);

        final int healthyCount =
        (allProducts.length - lowStockProducts.length).clamp(0, allProducts.length);
        final double healthRatio = allProducts.isEmpty
            ? 0.0
            : (healthyCount / allProducts.length).clamp(0.0, 1.0);
        final int healthPercent = (healthRatio * 100).round();

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dashboard',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Welcome back! Here\'s your store overview.',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Colors.grey.shade400,
                ),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.25,
                ),
                itemCount: cubit.dashboardStats.length,
                itemBuilder: (context, index) {
                  final DashboardStat item = cubit.dashboardStats[index];
                  return CreateGridView(
                    icon: item.icon,
                    num: item.value.round(),
                    des: item.label,
                    isDark: isDark,
                    context: context,
                  );

                },

              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: 165,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.0),
                  color: const Color(0xFF2563EB),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Inventory Health',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '$healthPercent%',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                          'Products with healthy stock',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey[200],
                          ),
                        ),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: healthRatio,
                          minHeight: 8,
                          backgroundColor: Colors.white.withValues(alpha: 0.25),
                          valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Low Stock Alerts',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 16),
              if (lowStockProducts.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'All products have healthy stock.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                    ),
                  ),
                )
              else
                ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: lowStockProducts.length,
                  separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final Products item = lowStockProducts[index];
                    return CreateListView(
                      context: context,
                      isDark: isDark,
                      name: item.product_name,
                      prand: item.qr,
                      num: item.stock,
                      price: item.price.toString()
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