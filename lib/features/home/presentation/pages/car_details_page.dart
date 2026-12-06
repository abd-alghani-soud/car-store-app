import 'package:car_store_app/core/constants/my_color.dart';
import 'package:car_store_app/core/route/app_route.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/core/widgets/main_button.dart';
import 'package:car_store_app/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:car_store_app/features/home/presentation/widgets/car_details/car_details_body_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class CarDetailsPage extends StatelessWidget {
  final Map<String, dynamic> carData;

  const CarDetailsPage({super.key, required this.carData});

  @override
  Widget build(BuildContext context) {
    final int carId = carData["id"] ?? 0;
    final String name = carData["name"] ?? "Maserati 867";
    final num rawPrice = carData["price"] ?? 54;
    final int price = rawPrice.toInt();
    final surfaceColor = Theme.of(context).colorScheme.surface;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(name),
        actions: [
          BlocBuilder<FavoriteBloc, FavoriteState>(
            bloc: getIt<FavoriteBloc>(),
            builder: (context, favState) {
              final bool isFav = carId > 0 &&
                  favState.favorites.any((f) => f.id == carId);

              return IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : MyColor.accentBlue,
                ).animate(key: ValueKey(isFav)).scale(
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1, 1),
                  duration: 300.ms,
                  curve: Curves.elasticOut,
                ),
                onPressed: () {
                  if (carId > 0) {
                    getIt<FavoriteBloc>()
                        .add(ToggleFavoriteEvent(carId: carId));
                  }
                },
              );
            },
          ),
        ],
      ),
      body: CarDetailsBodyWidget(carData: carData),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Total Price",
                  style: TextStyle(color: MyColor.textSecondary, fontSize: 12),
                ),
                const SizedBox(height: 2),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "\$$price",
                        style: const TextStyle(
                          color: MyColor.accentBlue,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const TextSpan(
                        text: " / day",
                        style: TextStyle(
                          color: MyColor.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(
              width: 160,
              child: MainButton(
                text: "Book Now",
                color: MyColor.accentBlue,
                textColor: Colors.white,
                onPressed: () {
                  GoRouter.of(context).push(AppRoute.kOrdersPage, extra: carData["carId"]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
