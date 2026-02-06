import 'package:flutter/material.dart' hide SearchBar;
import 'package:provider/provider.dart';

import '../../core/theme/app_color.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../../widgets/dashboard_widgets/other_dashboard_widgets.dart';
import '../../widgets/dashboard_widgets/top_bar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().fetchAllProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const TopBar(),
              const SizedBox(height: 15),
              const SearchBar(),
              const SizedBox(height: 20),
              Consumer<ProductViewModel>(
                builder: (context, vm, _) {
                  if (vm.searchQuery.isNotEmpty) {
                    return const SizedBox();
                  }
                  return const PromoBanner();
                },
              ),

              const SizedBox(height: 20),
              const CategorySection(),
              const SizedBox(height: 20),
              const SpecialHeader(),
              const SizedBox(height: 10),
              const ProductGrid(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
