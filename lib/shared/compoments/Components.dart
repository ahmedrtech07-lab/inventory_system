import 'package:flutter/material.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';

Widget MainIcon(double width, double height) => Container(
  width: width,
  height: height,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(12.0),
    color: const Color(0xFF2563EB),
  ),
  child: const Center(
    child: Icon(
      Icons.grid_view_rounded,
      size: 24,
      color: Colors.white,
    ),
  ),
);

Widget CreateGridView({
  required IconData icon,
  required int num,
  required String des,
  Color borderColor = const Color(0xFF232F46),
  required bool isDark,
  required BuildContext context,
}) {
  final Color textColor =
  isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
  final Color cardBorderColor =
  isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);

  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: cardBorderColor),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(icon, color: textColor, size: 22),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$num',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              des,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: textColor,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
Widget CreateListView({
  required BuildContext context,
  required bool isDark,
  required String name,
  required String prand,
  required int num,
  required String price,
  String? date,
  VoidCallback? onTap,
}) {
  final Color textColor =
  isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
  final Color mutedTextColor =
  isDark ? const Color(0xFFB8A394) : const Color(0xFF7A685B);
  final Color cardBorderColor =
  isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);
  final bool isOutOfStock = num <= 0;
  final Color badgeColor =
  isOutOfStock ? Colors.red.shade600 : Colors.amber.shade700;

  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 88),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cardBorderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: cardBorderColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.all_inbox_outlined,
                      size: 22,
                      color: Colors.deepOrange,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: textColor,
                        ),
                      ),
                      if (prand.trim().isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          prand,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                            color: mutedTextColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward,
                  size: 18,
                  color: mutedTextColor,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '$price EGP',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: textColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (num >= 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: badgeColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: badgeColor),
                    ),
                    child: Text(
                      isOutOfStock ? 'Out of stock' : '$num left',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: badgeColor,
                      ),
                    ),
                  )
                else if (date != null && date.trim().isNotEmpty)
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                      color: mutedTextColor,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
Widget CreateListView3({
  required BuildContext context,
  required bool isDark,
  required String name,
  required String prand,
  required String price,
  required String quantity

}) {
  final Color textColor =
  isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
  final Color mutedTextColor =
  isDark ? const Color(0xFFB8A394) : const Color(0xFF7A685B);
  final Color cardBorderColor =
  isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);
  final Color badgeColor =  Colors.amber.shade700;


  return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 88),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cardBorderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: cardBorderColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.all_inbox_outlined,
                      size: 22,
                      color: Colors.deepOrange,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: textColor,
                        ),
                      ),
                      if (prand.trim().isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          prand,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                            color: mutedTextColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: badgeColor),
                  ),
                  child: Text(
                    '$quantity',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: badgeColor,
                    ),
                  ),
                ),
                SizedBox(width: 6,),

                Text(
                  '$price EGP',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: textColor,
                  ),
                ),

              ],
            ),
    ),
  );
}
Widget CreateListView2({
  required BuildContext context,
  required bool isDark,
  required String name,
  required double Price,
  required int num,
  required int maxNum,
  VoidCallback? onDecrement,
  VoidCallback? onIncrement,
}) {
  final Color textColor =
  isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
  final Color mutedTextColor =
  isDark ? const Color(0xFFB8A394) : const Color(0xFF7A685B);
  final Color cardBorderColor =
  isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);

  final double totalNumber = Price * num;

  return Container(
    width: double.infinity,
    constraints: const BoxConstraints(minHeight: 88),
    decoration: BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: cardBorderColor),
    ),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${Price.toStringAsFixed(0)} EGP/unit',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: mutedTextColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF140D09) : const Color(0xFFF4ECE1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: cardBorderColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 30,
                  height: 32,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: num > 1 ? onDecrement : null,
                    icon: Icon(
                      Icons.remove,
                      size: 15,
                      color: num > 1 ? textColor : mutedTextColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    '$num',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  width: 30,
                  height: 32,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: num < maxNum ? onIncrement : null,
                    icon: Icon(
                      Icons.add,
                      size: 15,
                      color:
                      num < maxNum ? const Color(0xFF2563EB) : mutedTextColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 82),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                '${totalNumber.toStringAsFixed(0)} EGP',
                maxLines: 1,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: textColor,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget CreateTextFormField(
    AppCubit cubit,
    TextEditingController? controller,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChange,
    ValueChanged<String>? onSubmitted,
    String hintText,
    IconData? prefixIcon,
    Widget? suffixIcon,
    String? Function(String?)? onValidator,
    ) =>
    TextFormField(
      controller: controller,
      textInputAction: textInputAction,
      onFieldSubmitted: onSubmitted,
      onChanged: onChange,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor:
        cubit.isDark ? const Color(0xFF1E140F) : const Color(0xFFFDF9F4),
        prefixIcon: prefixIcon == null
            ? null
            : Icon(
          prefixIcon,
          color: cubit.isDark
              ? const Color(0xFFB8A394)
              : const Color(0xFF7A685B),
        ),
        suffixIcon: suffixIcon,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color:
            cubit.isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color:
            cubit.isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color:
            cubit.isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8),
            width: 2,
          ),
        ),
      ),
      validator: onValidator,
    );

Widget CreateAddButton(
    double height,
    VoidCallback? onPressed,
    String action,
    double fontSize,
    double? width,
    IconData icon,
    Color color
    ) =>
    SizedBox(
      width: width,
      height: height,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:  color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 14),
        ),
        icon: Icon(icon, size: fontSize + 2),
        label: Text(
          action,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );