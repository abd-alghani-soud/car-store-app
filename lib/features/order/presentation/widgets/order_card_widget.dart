import 'package:car_store_app/features/order/domain/entities/order_entity.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/my_color.dart';

class OrderCardWidget extends StatelessWidget {
  const OrderCardWidget({
    super.key,
    required this.order,
    required this.onCancelPressed,
  });

  final OrderEntity? order;
  final VoidCallback onCancelPressed;

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (order!.orderStatus) {
      case 'Approved':
        statusColor = Colors.green;
        break;
      case 'Pending':
        statusColor = Colors.orange;
        break;
      case 'Canceled':
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.blue;
    }

    final surfaceColor = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order!.carName!,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: onSurface,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  order!.orderStatus,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "Type: ${order?.orderType}",
            style: const TextStyle(color: MyColor.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            "Date: ${order?.createdAt}",
            style: const TextStyle(color: MyColor.textSecondary, fontSize: 13),
          ),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order!.totalPrice.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: MyColor.accentBlue,
                  fontSize: 14,
                ),
              ),
              order!.orderStatus != 'Canceled'
                  ? TextButton(
                      onPressed: onCancelPressed,
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.red),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ],
      ),
    );
  }
}
