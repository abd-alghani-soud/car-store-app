import 'package:bloc/bloc.dart';
import 'package:car_store_app/core/enums/status_enum.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/core/services/shared_preferences_service.dart';
import 'package:car_store_app/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:car_store_app/features/profile/domain/entities/profile_action_response_entity.dart';
import 'package:car_store_app/features/profile/domain/entities/profile_entity.dart';
import 'package:car_store_app/features/profile/domain/usecases/change_password_use_case.dart';
import 'package:car_store_app/features/profile/domain/usecases/delete_account_use_case.dart';
import 'package:car_store_app/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:car_store_app/features/profile/domain/usecases/update_profile_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'profile_state.dart';

@lazySingleton
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required this.getProfileUseCase,
    required this.changePasswordUseCase,
    required this.deleteAccountUseCase,
    required this.updateProfileUseCase,
  }) : super(ProfileState());
  final GetProfileUseCase getProfileUseCase;
  final ChangePasswordUseCase changePasswordUseCase;
  final DeleteAccountUseCase deleteAccountUseCase;
  final UpdateProfileUseCase updateProfileUseCase;

  //========================getProfileCubit========================
  Future<void> getProfile() async {
    emit(state.copyWith(getProfileStatus: StatusEnum.loading));
    final result = await getProfileUseCase.call();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            getProfileStatus: StatusEnum.failure,
            errMessage: failure.message,
          ),
        );
      },
      (profileInformation) {
        emit(
          state.copyWith(
            getProfileStatus: StatusEnum.success,
            profileInformation: profileInformation,
          ),
        );
      },
    );
  }

  //========================changePasswordCubit========================
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    emit(state.copyWith(changePasswordStatus: StatusEnum.loading));
    final result = await changePasswordUseCase.call(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            changePasswordStatus: StatusEnum.failure,
            errMessage: failure.message,
          ),
        );
      },
      (response) {
        emit(
          state.copyWith(
            changePasswordStatus: StatusEnum.success,
            profileActionResponse: response,
          ),
        );
        emit(state.copyWith(changePasswordStatus: StatusEnum.initial));
      },
    );
  }

  //========================updateProfileCubit========================
  Future<void> updateProfile({
    String? fullName,
    String? phoneNumber,
    String? address,
  }) async {
    emit(state.copyWith(updateProfileStatus: StatusEnum.loading));
    final result = await updateProfileUseCase.call(
      phoneNumber: phoneNumber,
      address: address,
      fullName: fullName,
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            updateProfileStatus: StatusEnum.failure,
            errMessage: failure.message,
          ),
        );
      },
      (response) {
        emit(
          state.copyWith(
            updateProfileStatus: StatusEnum.success,
            profileActionResponse: response,
          ),
        );
        emit(state.copyWith(updateProfileStatus: StatusEnum.initial));
      },
    );
  }

  //========================deleteAccountCubit========================
  Future<void> deleteAccount() async {
    emit(state.copyWith(deleteAccountStatus: StatusEnum.loading));
    final result = await deleteAccountUseCase.call();
    result.fold(
      (failure) {
        // print('ffffffffffffffffffffff $failure');
        emit(
          state.copyWith(
            deleteAccountStatus: StatusEnum.failure,
            errMessage: failure.message,
          ),
        );
      },
      (response) async {
        await SharedPreferencesService.removeToken();
        getIt<AuthCubit>().resetAuthState();
        emit(
          state.copyWith(
            deleteAccountStatus: StatusEnum.success,
            profileActionResponse: response,
          ),
        );
        emit(state.copyWith(deleteAccountStatus: StatusEnum.initial));
      },
    );
  }
}
