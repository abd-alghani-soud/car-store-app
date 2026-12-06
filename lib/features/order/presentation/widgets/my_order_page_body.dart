import 'package:car_store_app/core/component/function/show_snackbar.dart';
import 'package:car_store_app/core/enums/status_enum.dart';
import 'package:car_store_app/core/widgets/loading_widget.dart';
import 'package:car_store_app/features/order/presentation/manager/order_cubit/order_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/dependecies.dart';
import 'order_card_widget.dart';

class MyOrderPageBody extends StatefulWidget {
  const MyOrderPageBody({super.key});

  @override
  State<MyOrderPageBody> createState() => _MyOrderPageBodyState();
}

class _MyOrderPageBodyState extends State<MyOrderPageBody> {
  late final OrderCubit _orderCubit;

  @override
  void initState() {
    super.initState();
    _orderCubit = getIt<OrderCubit>();
    _orderCubit.getMyOrder();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return BlocConsumer<OrderCubit, OrderState>(
      bloc: _orderCubit,
      listener: (context, state) {
        if (state.cancelOrderStatus == StatusEnum.success) {
          _orderCubit.resetState();
          showSnackBar(
            message: 'Order cancelled successfully',
            icon: Icons.offline_pin_outlined,
            iconColor: Colors.green,
            context: context,
          );
          _orderCubit.getMyOrder();
        }
        if (state.cancelOrderStatus == StatusEnum.failure) {
          showSnackBar(
            message: state.errMessage ?? 'something went wrong!',
            icon: Icons.cancel_outlined,
            iconColor: Colors.red,
            context: context,
          );
        }
        if (state.getMyOrderStatus == StatusEnum.failure) {
          showSnackBar(
            message: state.errMessage ?? 'something went wrong!',
            icon: Icons.cancel_outlined,
            iconColor: Colors.red,
            context: context,
          );
        }
      },
      builder: (context, state) {
        final allOrders = state.myOrders ?? [];
        final activeOrders =
            allOrders.where((o) => o.orderStatus != 'Canceled').toList();

        if (state.getMyOrderStatus == StatusEnum.success) {
          if (activeOrders.isEmpty) {
            return Center(
              child: Text(
                'You have not placed any orders yet !',
                style: TextStyle(color: onSurface, fontSize: 16, fontWeight: FontWeight.w500),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: activeOrders.length,
            itemBuilder: (context, index) {
              return OrderCardWidget(
                order: activeOrders[index],
                onCancelPressed: () {
                  _orderCubit.cancelOrder(activeOrders[index].orderId);
                },
              );
            },
          );
        }
        if (state.getMyOrderStatus == StatusEnum.loading) {
          return const LoadingWidget();
        }
        return const SizedBox(height: 400);
      },
    );
  }
}
