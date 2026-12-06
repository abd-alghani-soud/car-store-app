import 'package:car_store_app/core/component/function/show_snackbar.dart';
import 'package:car_store_app/core/cubit/theme_cubit.dart';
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
          final onSurface = Theme.of(context).colorScheme.onSurface;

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
                          style: TextStyle(
                            color: onSurface,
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
                    BlocBuilder<ThemeCubit, ThemeState>(
                      bloc: getIt<ThemeCubit>(),
                      builder: (context, themeState) {
                        final bool isDark = themeState is DarkTheme;
                        final surfaceColor = Theme.of(context).colorScheme.surface;
                        final textColor = Theme.of(context).colorScheme.onSurface;

                        return Material(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(18),
                          elevation: 1,
                          shadowColor: Colors.black.withOpacity(0.04),
                          child: InkWell(
                            onTap: () {
                              getIt<ThemeCubit>().toggleTheme();
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: double.infinity,
                              height: 64,
                              padding: const EdgeInsets.symmetric(horizontal: 18),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(milliseconds: 300),
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? MyColor.accentBlue.withOpacity(0.2)
                                              : Colors.amber.withOpacity(0.2),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          isDark
                                              ? Icons.nightlight_round
                                              : Icons.wb_sunny_rounded,
                                          color: isDark
                                              ? MyColor.accentCyan
                                              : Colors.amber,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'App Theme',
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            isDark ? 'Dark Mode' : 'Light Mode',
                                            style: const TextStyle(
                                              color: MyColor.textSecondary,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Switch.adaptive(
                                    value: isDark,
                                    activeThumbColor: MyColor.accentBlue,
                                    activeTrackColor: MyColor.accentBlue.withOpacity(0.3),
                                    inactiveThumbColor: Colors.amber,
                                    inactiveTrackColor: Colors.amber.withOpacity(0.2),
                                    onChanged: (val) {
                                      getIt<ThemeCubit>().toggleTheme();
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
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
