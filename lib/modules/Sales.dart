import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Invoice.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class Salesscreen extends StatelessWidget {
  const Salesscreen({super.key});

  DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final AppCubit cubit = AppCubit.get(context);

        final DateTime now = DateTime.now();
        final DateTime twoDaysAgo = now.subtract(const Duration(days: 2));

        final List<Invoice> recentInvoices = cubit.allInvoice.where((invoice) {
          final DateTime? created = _parseDate(invoice.createdAt);
          if (created == null) return false;
          return !created.isBefore(twoDaysAgo) && !created.isAfter(now);
        }).toList();

        final int transactionsCount = recentInvoices.length;
        double totalSales = 0.0;
        for (final invoice in recentInvoices) {
          totalSales += invoice.totalPrice;
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Sales',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 155),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.0),
                  color: const Color(0xFF2563EB),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Sales (Last 2 Days)',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[200],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${totalSales.toStringAsFixed(2)} EGP',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$transactionsCount transactions',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[200],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Recent Transaction',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              if (recentInvoices.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text('No transactions in the last 2 days'),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final Invoice invoice = recentInvoices[index];

                    return CreateListView(
                      context: context,
                      isDark: cubit.isDark,
                      name: invoice.invoiceName,
                      prand: '',
                      num: -1,
                      price: invoice.totalPrice.toStringAsFixed(2),
                      date: invoice.createdAt.toString(),
                      onTap: (){
                        cubit.openInventoryDetails(invoice);

                      }
                    );
                  },
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemCount: recentInvoices.length,
                ),
            ],
          ),
        );
      },
    );
  }
}