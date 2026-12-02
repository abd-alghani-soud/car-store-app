import 'package:car_store_app/core/enums/status_enum.dart';
import 'package:car_store_app/core/route/app_route.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/core/services/shared_preferences_service.dart';
import 'package:car_store_app/core/widgets/error_message_widget.dart';
import 'package:car_store_app/core/widgets/loading_widget.dart';
import 'package:car_store_app/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:car_store_app/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/my_color.dart';
import '../../../../core/widgets/main_button.dart';

class LoginSubmitButton extends StatelessWidget {
  const LoginSubmitButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      bloc: getIt<AuthCubit>(),
      listenWhen: (previous, current) {
        return previous.loginStatus != current.loginStatus;
      },
      listener: (context, state) async {
        if (state.loginStatus == StatusEnum.success) {
          if (state.loginInf != null && state.loginInf!.token.isNotEmpty) {
            await SharedPreferencesService.storeToken(state.loginInf!.token);
            getIt<FavoriteBloc>().add(GetMyFavoritesEvent());
          }
          if (context.mounted) {
            GoRouter.of(context).go(AppRoute.kMainPage);
          }
        }
      },
      builder: (context, state) {
        final isLoading = state.loginStatus == StatusEnum.loading;
        if (isLoading) {
          return const LoadingWidget();
        }
        return Column(
          children: [
            if (state.loginStatus == StatusEnum.failure && state.messageError != null) ...[
              ErrorMessageWidget(messageError: state.messageError!),
              const SizedBox(height: 16),
            ],
            MainButton(
              text: 'Login',
              textColor: MyColor.background,
              fontSize: 14,
              fontWeight: FontWeight.normal,
              width: 330,
              height: 50,
              color: MyColor.accentBlue,
              borderRadius: BorderRadius.circular(22),
              onPressed: onPressed,
            ),
          ],
        );
      },
    );
  }
}
