part of 'profile_cubit.dart';

@immutable
class ProfileState extends Equatable {
  final StatusEnum? getProfileStatus;
  final StatusEnum? changePasswordStatus;
  final StatusEnum? updateProfileStatus;
  final StatusEnum? deleteAccountStatus;
  final String? errMessage;
  final ProfileEntity? profileInformation;
  final ProfileActionResponseEntity? profileActionResponse;

  ProfileState({
    this.getProfileStatus = StatusEnum.initial,
    this.changePasswordStatus = StatusEnum.initial,
    this.updateProfileStatus = StatusEnum.initial,
    this.deleteAccountStatus = StatusEnum.initial,
    this.errMessage,
    this.profileInformation,
    this.profileActionResponse,
  });

  @override
  List<Object?> get props => [
    getProfileStatus,
    changePasswordStatus,
    updateProfileStatus,
    deleteAccountStatus,
    errMessage,
    profileInformation,
    profileActionResponse,
  ];

  ProfileState copyWith({
    StatusEnum? getProfileStatus,
    StatusEnum? changePasswordStatus,
    StatusEnum? updateProfileStatus,
    StatusEnum? deleteAccountStatus,
    String? errMessage,
    ProfileEntity? profileInformation,
    ProfileActionResponseEntity? profileActionResponse,
  }) {
    return ProfileState(
      getProfileStatus: getProfileStatus ?? this.getProfileStatus,
      changePasswordStatus: changePasswordStatus ?? this.changePasswordStatus,
      updateProfileStatus: updateProfileStatus ?? this.updateProfileStatus,
      deleteAccountStatus: deleteAccountStatus ?? this.deleteAccountStatus,
      errMessage: errMessage ?? this.errMessage,
      profileInformation: profileInformation ?? this.profileInformation,
      profileActionResponse:
          profileActionResponse ?? this.profileActionResponse,
    );
  }
}
