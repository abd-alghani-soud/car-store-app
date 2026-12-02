import 'package:car_store_app/core/constants/my_color.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:car_store_app/features/favorites/presentation/pages/favorite_page.dart';
import 'package:car_store_app/features/home/presentation/pages/home_page.dart';
import 'package:car_store_app/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import '../../../order/presentation/pages/my_order_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final ValueNotifier<int> _currentIndexNotifier = ValueNotifier<int>(0);

  final List<Widget> _pages = const [
    HomePage(),
    FavoritePage(),
    MyOrderPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    getIt<FavoriteBloc>().add(GetMyFavoritesEvent());
  }

  @override
  void dispose() {
    _currentIndexNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _currentIndexNotifier,
      builder: (context, currentIndex, child) {
        return Scaffold(
          body: _pages[currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) => _currentIndexNotifier.value = index,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: MyColor.accentBlue,
            unselectedItemColor: MyColor.textSecondary,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_border),
                activeIcon: Icon(Icons.favorite),
                label: 'Favorites',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long_outlined),
                activeIcon: Icon(Icons.receipt_long),
                label: 'Orders',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
