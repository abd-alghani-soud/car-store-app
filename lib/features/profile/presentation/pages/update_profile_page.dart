import 'package:car_store_app/features/profile/presentation/widgets/update_profile_body.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UpdateProfilePage extends StatelessWidget {
  const UpdateProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        title: const Text(
          "Update Profile",
        ),
      ),
      body: const UpdateProfileBody(),
    );
  }
}
