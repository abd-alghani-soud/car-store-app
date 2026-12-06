import 'package:car_store_app/core/component/function/show_snackbar.dart';
import 'package:car_store_app/core/constants/my_color.dart';
import 'package:car_store_app/core/enums/status_enum.dart';
import 'package:car_store_app/core/widgets/loading_widget.dart';
import 'package:car_store_app/features/order/presentation/manager/order_cubit/order_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../core/widgets/main_text_field.dart';

class InstallmentFormWidget extends StatefulWidget {
  const InstallmentFormWidget({
    super.key,
    required this.carId,
    required this.orderCubit,
  });

  final int carId;
  final OrderCubit orderCubit;

  @override
  State<InstallmentFormWidget> createState() => _InstallmentFormWidgetState();
}

class _InstallmentFormWidgetState extends State<InstallmentFormWidget> {
  final TextEditingController _monthsController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _monthsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final inputBg = Theme.of(context).inputDecorationTheme.fillColor ?? MyColor.inputFill;

    return ListView(
      children: [
        Text(
          "installment details",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: onSurface),
        ),
        const SizedBox(height: 12),
        MainTextField(
          controller: _monthsController,
          keyboardType: TextInputType.number,
          label: 'installment month',
          borderColor: MyColor.primaryColor,
          fillColor: inputBg,
        ),
        const SizedBox(height: 12),
        MainTextField(
          controller: _notesController,
          label: 'Notes user',
          hint: '(Optional)',
          fillColor: inputBg,
          borderColor: MyColor.primaryColor,
        ),
        const SizedBox(height: 12),
        BlocConsumer<OrderCubit, OrderState>(
          bloc: widget.orderCubit,
          listenWhen: (previous, current) {
            return previous.installmentOrderStatus != current.installmentOrderStatus;
          },
          listener: (context, state) {
            if (state.installmentOrderStatus == StatusEnum.success) {
              showSnackBar(
                message: 'purchased successfully',
                icon: Icons.offline_pin_outlined,
                iconColor: Colors.green,
                context: context,
              );
              _monthsController.clear();
              _notesController.clear();
            }
            if (state.installmentOrderStatus == StatusEnum.failure) {
              showSnackBar(
                message: state.errMessage ?? 'something went wrong!',
                icon: Icons.cancel_outlined,
                iconColor: Colors.red,
                context: context,
              );
            }
          },
          builder: (context, state) {
            if (state.installmentOrderStatus == StatusEnum.initial ||
                state.installmentOrderStatus == StatusEnum.success ||
                state.installmentOrderStatus == StatusEnum.failure) {
              return MainButton(
                text: 'Confirm',
                color: MyColor.accentBlue,
                textColor: Colors.white,
                fontSize: 12,
                borderRadius: BorderRadius.circular(18),
                onPressed: _submitInstallmentOrder,
              );
            }
            if (state.installmentOrderStatus == StatusEnum.loading) {
              return const Center(child: LoadingWidget());
            }
            return const SizedBox();
          },
        ),
      ],
    );
  }

  void _submitInstallmentOrder() {
    final installMonth = int.tryParse(_monthsController.text);
    if (installMonth == null || installMonth <= 0) {
      showSnackBar(
        message: 'Please enter valid installment months!',
        icon: Icons.warning_amber_outlined,
        iconColor: Colors.yellow,
        context: context,
      );
      return;
    }
    widget.orderCubit.installmentOrder(
      widget.carId,
      _notesController.text,
      installMonth,
    );
  }
}
