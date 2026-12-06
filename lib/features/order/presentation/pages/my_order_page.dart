import 'package:car_store_app/features/order/presentation/widgets/my_order_page_body.dart';
import 'package:flutter/material.dart';

class MyOrderPage extends StatelessWidget {
  const MyOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "My Order",
        ),
      ),
      body: MyOrderPageBody(),
    );
  }
}
