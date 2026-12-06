import 'package:car_store_app/features/order/presentation/widgets/orders_page_body.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key, required this.carId});
  final int carId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        title: const Text(
          "Order",
        ),
      ),
      body: OrdersPageBody(carId: carId),
    );
  }
}
