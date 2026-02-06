import 'package:flutter/material.dart';
import '../../core/theme/app_color.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _iconBox(Icons.grid_view_rounded),
        _iconBox(Icons.notifications_none_rounded),
      ],
    );
  }

  Widget _iconBox(IconData icon) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: AppColors.softGrey,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Icon(icon, color: AppColors.textPrimary),
    );
  }
}
