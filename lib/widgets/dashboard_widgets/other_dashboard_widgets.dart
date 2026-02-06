import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_mini_app/view/dashboard/product_detail_screen.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_color.dart';
import '../../models/product_model.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../../viewmodels/wishlist_viewmodel.dart';

class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.softGrey,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(CupertinoIcons.search, color: Colors.grey.shade700),
          const SizedBox(width: 8),

          Expanded(
            child: TextField(
              onChanged: (v) =>
                  context.read<ProductViewModel>().setSearchQuery(v),
              decoration: const InputDecoration(
                hintText: "Search...",
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),

          InkWell(
            onTap: () {
              // placeholder for filter icon
            },
            child: const Icon(Icons.tune_rounded, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  final _pageCtrl = PageController(viewportFraction: 1);
  int _index = 0;

  final List<String> banners = const [
    "https://img.freepik.com/free-psd/black-friday-big-sale-social-media-post-design-template_47987-25239.jpg?semt=ais_hybrid&w=740&q=80",
    "https://img.freepik.com/free-vector/twitter-header-template-valentines-day-celebration_23-2151124455.jpg?semt=ais_hybrid&w=740&q=80",
    "https://marketplace.canva.com/EAGy7l9gA1M/1/0/800w/canva-black-and-yellow-modern-flash-sale-instagram-post-W6sXWyY_7GU.jpg",
    "https://img.pikbest.com/templates/20240715/e-commerce-product-banner-design-with-green-colors_10669967.jpg!sw800",
  ];

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: PageView.builder(
              controller: _pageCtrl,
              itemCount: banners.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: AppColors.softGrey,
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CachedNetworkImage(
                          fit: BoxFit.cover,
                          imageUrl: banners[i],
                        ),
                      ),
                      Positioned.fill(
                        child: Container(color: Colors.black.withOpacity(0.18)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Spacer(),
                            SizedBox(
                              height: 34,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                ),
                                onPressed: () {},
                                child: const Text(
                                  "Shop Now",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          /// dots indicator (small)
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(banners.length, (i) {
                final active = i == _index;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  height: 6,
                  width: active ? 16 : 6,
                  decoration: BoxDecoration(
                    color: active
                        ? Colors.white
                        : Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class CategorySection extends StatefulWidget {
  const CategorySection({super.key});

  @override
  State<CategorySection> createState() => _CategorySectionState();
}

class _CategorySectionState extends State<CategorySection> {
  int selected = 0;

  final List<_CatItem> cats = const [
    _CatItem("All", Icons.grid_view_rounded),
    _CatItem("electronics", Icons.electric_bolt_outlined),
    _CatItem("Men's", Icons.man),
    _CatItem("jewelery", Icons.watch),
    _CatItem("women's", Icons.woman),
  ];

  String _mapToApiCategory(String label) {
    if (label == "Men's") return "men's clothing";
    if (label == "women's") return "women's clothing";
    return label; // electronics, jewelery already correct
  }

  void _onCategoryTap(BuildContext context, int index) {
    setState(() => selected = index);

    final label = cats[index].label;

    if (label == "All") {
      context.read<ProductViewModel>().fetchAllProducts();
      return;
    }

    final apiCategory = _mapToApiCategory(label);
    context.read<ProductViewModel>().fetchProductsByCategory(apiCategory);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final isSel = selected == index;
          final item = cats[index];

          return InkWell(
            onTap: () => _onCategoryTap(context, index),
            borderRadius: BorderRadius.circular(14),
            child: Column(
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: isSel ? AppColors.primaryLight : AppColors.softGrey,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSel ? AppColors.primary : Colors.transparent,
                      width: 1.2,
                    ),
                  ),
                  child: Icon(
                    item.icon,
                    color: isSel ? AppColors.primary : Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSel ? FontWeight.w700 : FontWeight.w500,
                    color: isSel ? AppColors.textPrimary : Colors.grey[700],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CatItem {
  final String label;
  final IconData icon;

  const _CatItem(this.label, this.icon);
}

class SpecialHeader extends StatelessWidget {
  const SpecialHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Special For You",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          "See all",
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductViewModel>(
      builder: (context, vm, child) {
        if (vm.isLoading) {
          return const Padding(
            padding: EdgeInsets.only(top: 30),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (vm.error != null) {
          return Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Center(
              child: Text(vm.error!, style: const TextStyle(color: Colors.red)),
            ),
          );
        }

        final list = vm.filteredProducts;

        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.only(top: 20),
            child: Center(child: Text("No products found")),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.74,
          ),
          itemBuilder: (context, index) {
            final p = list[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(productId: p.id),
                  ),
                );
              },
              child: _ProductCardDynamic(product: p),
            );
          },
        );
      },
    );
  }
}

class _ProductCardDynamic extends StatelessWidget {
  final ProductModel product;

  const _ProductCardDynamic({required this.product});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),

              Expanded(
                child: Center(
                  child: Image.network(
                    product.image,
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
                product.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 6),

              Row(
                children: [
                  Text(
                    "\$${product.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  const _Dot(Colors.black),
                  const SizedBox(width: 6),
                  const _Dot(Color(0xFF2D9CDB)),
                  const SizedBox(width: 6),
                  const _Dot(Color(0xFF27AE60)),
                  const SizedBox(width: 6),
                  const _Dot(Color(0xFFEB5757)),
                ],
              ),
            ],
          ),
        ),

        Positioned(
          right: 0,
          top: 0,
          child: Consumer<WishlistViewModel>(
            builder: (context, wvm, _) {
              final isFav = wvm.isInWishlist(product.id);

              return InkWell(
                onTap: () async {
                  await context.read<WishlistViewModel>().toggle(product);
                },
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(18),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              );
            },
          ),
        ),
      ],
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
