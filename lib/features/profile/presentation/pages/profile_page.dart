import 'package:car_store_app/core/constants/my_color.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:car_store_app/features/profile/presentation/widgets/profile_page_body.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    getIt<ProfileCubit>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.background,
      body: ProfilePageBody(),
    );
  }
}
