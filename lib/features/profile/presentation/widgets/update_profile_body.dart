import 'package:car_store_app/core/component/function/app_validate.dart';
import 'package:car_store_app/core/component/function/show_snackbar.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/features/profile/domain/entities/profile_entity.dart';
import 'package:car_store_app/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/my_color.dart';
import '../../../../core/enums/status_enum.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../core/widgets/main_text_field.dart';

class UpdateProfileBody extends StatefulWidget {
  const UpdateProfileBody({super.key});

  @override
  State<UpdateProfileBody> createState() => _UpdateProfileBodyState();
}

class _UpdateProfileBodyState extends State<UpdateProfileBody> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  bool _isPopulated = false;

  void _populateFields(ProfileEntity? profile) {
    if (profile != null && !_isPopulated) {
      _fullNameController.text = profile.fullName ?? '';
      _phoneNumberController.text = profile.phone ?? '';
      _addressController.text = profile.address ?? '';
      _isPopulated = true;
    }
  }

  @override
  void initState() {
    super.initState();
    final profile = getIt<ProfileCubit>().state.profileInformation;
    if (profile != null) {
      _populateFields(profile);
    } else {
      getIt<ProfileCubit>().getProfile();
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneNumberController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      bloc: getIt<ProfileCubit>(),
      listenWhen: (previous, current) {
        return previous.updateProfileStatus != current.updateProfileStatus ||
            previous.profileInformation != current.profileInformation;
      },
      listener: (context, state) {
        if (state.profileInformation != null) {
          _populateFields(state.profileInformation);
        }
        if (state.updateProfileStatus == StatusEnum.success) {
          showSnackBar(
            message: state.profileActionResponse?.message ?? 'Profile updated successfully',
            icon: Icons.offline_pin_outlined,
            iconColor: Colors.green,
            context: context,
          );
          GoRouter.of(context).pop(true);
        }
        if (state.updateProfileStatus == StatusEnum.failure) {
          showSnackBar(
            message: state.errMessage ?? 'something went wrong!',
            icon: Icons.cancel_outlined,
            iconColor: Colors.red,
            context: context,
          );
        }
      },
      builder: (context, state) {
        if (state.getProfileStatus == StatusEnum.loading && state.profileInformation == null) {
          return const Center(child: LoadingWidget());
        }

        return Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 120),
              MainTextField(
                controller: _fullNameController,
                fillColor: MyColor.inputFill,
                borderColor: MyColor.primaryColor,
                hint: 'Full Name',
              ),
              const SizedBox(height: 16),
              MainTextField(
                controller: _phoneNumberController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return null;
                  return validateNumber(value);
                },
                keyboardType: TextInputType.number,
                fillColor: MyColor.inputFill,
                borderColor: MyColor.primaryColor,
                hint: 'Phone Number',
              ),
              const SizedBox(height: 16),
              MainTextField(
                controller: _addressController,
                fillColor: MyColor.inputFill,
                borderColor: MyColor.primaryColor,
                hint: 'Address',
              ),
              const SizedBox(height: 32),
              if (state.updateProfileStatus == StatusEnum.loading)
                const LoadingWidget()
              else
                MainButton(
                  width: double.infinity,
                  text: 'Confirm',
                  color: MyColor.accentBlue,
                  textColor: Colors.white,
                  fontSize: 12,
                  borderRadius: BorderRadius.circular(18),
                  onPressed: () {
                    final hasAnyInput =
                        _addressController.text.trim().isNotEmpty ||
                        _fullNameController.text.trim().isNotEmpty ||
                        _phoneNumberController.text.trim().isNotEmpty;

                    if (!hasAnyInput) {
                      showSnackBar(
                        message: 'please fill in at least one field to update.',
                        icon: Icons.warning_amber_outlined,
                        iconColor: Colors.yellow,
                        context: context,
                      );
                      return;
                    }

                    if (_formKey.currentState!.validate()) {
                      final fullName = _fullNameController.text.trim();
                      final address = _addressController.text.trim();
                      final phone = _phoneNumberController.text.trim();

                      getIt<ProfileCubit>().updateProfile(
                        fullName: fullName.isEmpty ? null : fullName,
                        address: address.isEmpty ? null : address,
                        phoneNumber: phone.isEmpty ? null : phone,
                      );
                    }
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
