import 'package:car_store_app/core/component/function/show_snackbar.dart';
import 'package:car_store_app/core/enums/status_enum.dart';
import 'package:car_store_app/core/route/app_route.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/core/widgets/error_message_widget.dart';
import 'package:car_store_app/core/widgets/loading_widget.dart';
import 'package:car_store_app/core/widgets/main_button.dart';
import 'package:car_store_app/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/component/function/show_dialog_function.dart';
import '../../../../core/constants/my_color.dart';
import 'custom_profile_option_card.dart';

class ProfilePageBody extends StatelessWidget {
  const ProfilePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      bloc: getIt<ProfileCubit>(),
      listenWhen: (previous, current) {
        return previous.deleteAccountStatus != current.deleteAccountStatus;
      },
      listener: (context, state) {
        if (state.deleteAccountStatus == StatusEnum.success) {
          showSnackBar(
            message: state.profileActionResponse?.message ?? 'Account deleted successfully',
            icon: Icons.offline_pin_outlined,
            iconColor: Colors.green,
            context: context,
          );
          GoRouter.of(context).go(AppRoute.kLoginPage);
        }
        if (state.deleteAccountStatus == StatusEnum.failure) {
          showSnackBar(
            message: state.errMessage ?? 'something went wrong!',
            icon: Icons.cancel_outlined,
            iconColor: Colors.red,
            context: context,
          );
        }
      },
      builder: (context, state) {
        if (state.getProfileStatus == StatusEnum.loading) {
          return const Center(child: LoadingWidget());
        }

        if (state.getProfileStatus == StatusEnum.failure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ErrorMessageWidget(
                  messageError: state.errMessage ?? 'something went wrong!',
                ),
                const SizedBox(height: 16),
                MainButton(
                  width: 140,
                  text: 'Retry',
                  color: MyColor.primaryColor,
                  textColor: Colors.white,
                  onPressed: () {
                    getIt<ProfileCubit>().getProfile();
                  },
                ),
              ],
            ),
          );
        }

        if (state.getProfileStatus == StatusEnum.success) {
          final isDeleting = state.deleteAccountStatus == StatusEnum.loading;

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    const SizedBox(height: 80),
                    Column(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/images/random/istockphoto-1300845620-612x612.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          state.profileInformation?.fullName ?? '',
                          style: const TextStyle(
                            color: MyColor.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          state.profileInformation?.email ?? '',
                          style: const TextStyle(
                            color: MyColor.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    CustomProfileOptionCard(
                      title: 'Change Password',
                      onTap: () {
                        GoRouter.of(context).push(AppRoute.kChangePasswordPage);
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomProfileOptionCard(
                      title: 'Update Profile',
                      onTap: () async {
                        final update = await GoRouter.of(
                          context,
                        ).push(AppRoute.kUpdateProfilePage);
                        if (update == true && context.mounted) {
                          getIt<ProfileCubit>().getProfile();
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomProfileOptionCard(
                      title: 'Delete account',
                      textColor: Colors.red,
                      onTap: () async {
                        final confirmed = await showDialogFunction(
                          context,
                          title: 'Delete Account',
                          confirmButton: 'Delete',
                          content:
                              'Are you sure you want to delete your account? This action cannot be undone.',
                        );
                        if (confirmed == true) {
                          getIt<ProfileCubit>().deleteAccount();
                        }
                      },
                    ),
                  ],
                ),
              ),
              if (isDeleting)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(child: LoadingWidget()),
                ),
            ],
          );
        }

        return const SizedBox();
      },
    );
  }
}
