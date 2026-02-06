import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_mini_app/view/dashboard/cart_screen.dart';
import 'package:flutter_e_commerce_mini_app/view/dashboard/dashboard_screen.dart';
import 'package:flutter_e_commerce_mini_app/view/dashboard/profile_screen.dart';
import 'package:flutter_e_commerce_mini_app/view/dashboard/wishlist_screen.dart';
import 'package:flutter_e_commerce_mini_app/viewmodels/bottom_nav_viewmodel.dart';
import 'package:provider/provider.dart';

class BottomNavScreen extends StatelessWidget {
  const BottomNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navVM = context.watch<BottomNavViewModel>();

    const List<Widget> allScreens = [
      DashboardScreen(),
      CartScreen(),
      WishlistScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      body: allScreens[navVM.currentIndex],

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(icon: Icons.home_outlined, index: 0),
            _NavItem(icon: Icons.shopping_cart_outlined, index: 1),
            _NavItem(icon: Icons.favorite_border, index: 2),
            _NavItem(icon: Icons.person_outline, index: 3),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final int index;

  const _NavItem({required this.icon, required this.index});

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.select<BottomNavViewModel, int>(
          (vm) => vm.currentIndex,
    );

    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => context.read<BottomNavViewModel>().changeIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFFFF7A00) : Colors.grey,
            size: 25,
          ),
          const SizedBox(height: 4),
          if (isSelected)
            Container(
              height: 6,
              width: 6,
              decoration: const BoxDecoration(
                color: Color(0xFFFF7A00),
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
