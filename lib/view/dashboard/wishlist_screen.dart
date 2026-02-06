import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_mini_app/view/dashboard/product_detail_screen.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_color.dart';
import '../../viewmodels/wishlist_viewmodel.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.scaffold,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Wishlist",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Consumer<WishlistViewModel>(
            builder: (context, vm, _) {
              if (vm.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (vm.error != null) {
                return Center(
                  child: Text(
                    vm.error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }

              if (vm.items.isEmpty) {
                return const Center(child: Text("Wishlist is empty"));
              }

              return GridView.builder(
                itemCount: vm.items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.74,
                ),
                itemBuilder: (context, index) {
                  final item = vm.items[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailScreen(productId: item.productId),
                        ),
                      );
                    },
                    child: _WishlistCard(item: item),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _WishlistCard extends StatelessWidget {
  final dynamic item; // WishlistItemModel
  const _WishlistCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Container(
              height: 28,
              width: 28,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: InkWell(
                onTap: () {
                  context.read<WishlistViewModel>().remove(item.productId);
                },
                child: const Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),

          const SizedBox(height: 4),

          Expanded(
            child: Center(
              child: Image.network(
                item.image,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image_not_supported),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "\$${(item.price as num).toStringAsFixed(2)}",
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 6),

          Row(
            children: const [
              _Dot(Color(0xFFFF7A00)),
              SizedBox(width: 6),
              _Dot(Color(0xFF2D9CDB)),
              SizedBox(width: 6),
              _Dot(Color(0xFF27AE60)),
              SizedBox(width: 6),
              _Dot(Color(0xFFEB5757)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;

  const _Dot(this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      width: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
