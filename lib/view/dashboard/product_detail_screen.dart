import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_color.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../../viewmodels/wishlist_viewmodel.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final ValueNotifier<int> _qty = ValueNotifier<int>(1);
  final ValueNotifier<int> _tabIndex = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().fetchProductDetail(widget.productId);
    });
  }

  @override
  void dispose() {
    _qty.dispose();
    _tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: Consumer<ProductViewModel>(
          builder: (context, vm, _) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (vm.error != null) {
              return Center(
                child: Text(vm.error!, style: const TextStyle(color: Colors.red)),
              );
            }

            final product = vm.productDetail;
            if (product == null) {
              return const Center(child: Text("No product details found"));
            }

            return Stack(
              children: [
                Positioned.fill(
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      _TopActions(productId: product.id),
                      const SizedBox(height: 8),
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

                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          _ImgDot(active: false),
                          _ImgDot(active: true),
                          _ImgDot(active: false),
                          _ImgDot(active: false),
                        ],
                      ),
                      const SizedBox(height: 160), // space for bottom sheet
                    ],
                  ),
                ),

                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.52,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(26),
                        topRight: Radius.circular(26),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 18,
                          offset: const Offset(0, -6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "\$${product.price.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Color(0xFFFFB020),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "${product.rating.rate}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "(${product.rating.count} Review)",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const Spacer(),
                            const Text(
                              "Seller: ",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const Text(
                              "Syed Noman",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        const Text(
                          "Color",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: const [
                            _ColorDot(color: Color(0xFF2D2D2D), selected: true),
                            SizedBox(width: 10),
                            _ColorDot(color: Color(0xFFFF7A00)),
                            SizedBox(width: 10),
                            _ColorDot(color: Color(0xFFEB5757)),
                            SizedBox(width: 10),
                            _ColorDot(color: Color(0xFF2D9CDB)),
                            SizedBox(width: 10),
                            _ColorDot(color: Color(0xFFBDBDBD)),
                          ],
                        ),

                        const SizedBox(height: 14),

                        ValueListenableBuilder<int>(
                          valueListenable: _tabIndex,
                          builder: (context, t, _) {
                            return Row(
                              children: [
                                _TabPill(
                                  text: "Description",
                                  active: t == 0,
                                  onTap: () => _tabIndex.value = 0,
                                ),
                                const SizedBox(width: 10),
                                _TabText(
                                  text: "Specifications",
                                  active: t == 1,
                                  onTap: () => _tabIndex.value = 1,
                                ),
                                const SizedBox(width: 16),
                                _TabText(
                                  text: "Reviews",
                                  active: t == 2,
                                  onTap: () => _tabIndex.value = 2,
                                ),
                              ],
                            );
                          },
                        ),

                        const SizedBox(height: 10),

                        Expanded(
                          child: ValueListenableBuilder<int>(
                            valueListenable: _tabIndex,
                            builder: (context, t, _) {
                              final text = switch (t) {
                                0 => product.description,
                                1 => "• Category: ${product.category}\n"
                                    "• Rating: ${product.rating.rate}\n"
                                    "• Reviews: ${product.rating.count}\n"
                                    "• (Demo specs — API me specs field nahi hota)",
                                _ => "⭐ ${product.rating.rate} / 5\n"
                                    "Total Reviews: ${product.rating.count}\n\n"
                                    "(Demo reviews UI — API me actual reviews list nahi hoti)",
                              };

                              return SingleChildScrollView(
                                child: Text(
                                  text,
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    height: 1.4,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            _QtyPill(qty: _qty),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SizedBox(
                                height: 48,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 2,
                                  ),
                                  onPressed: () {
                                    final cartVM = context.read<CartViewModel>();

                                    // If your CartViewModel supports qty:
                                    // cartVM.addToCart(product, qty: _qty.value);

                                    // else fallback:
                                    for (int i = 0; i < _qty.value; i++) {
                                      cartVM.addToCart(product);
                                    }

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text("Added to cart")),
                                    );
                                  },
                                  child: const Text(
                                    "Add to Cart",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TopActions extends StatelessWidget {
  final int productId;
  const _TopActions({required this.productId});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          _CircleIcon(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: () => Navigator.pop(context),
          ),
          const Spacer(),
          _CircleIcon(
            icon: Icons.share_outlined,
            onTap: () {
              // optional share logic later
            },
          ),
          const SizedBox(width: 10),
          Consumer<WishlistViewModel>(
            builder: (context, wvm, _) {
              final fav = wvm.isInWishlist(productId);
              return _CircleIcon(
                icon: fav ? Icons.favorite : Icons.favorite_border,
                onTap: () {
                  // Detail screen me toggle karna ho to:
                  final vm = context.read<ProductViewModel>();
                  final p = vm.productDetail;
                  if (p != null) {
                    context.read<WishlistViewModel>().toggle(p);
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.textPrimary, size: 20),
      ),
    );
  }
}

class _ImgDot extends StatelessWidget {
  final bool active;
  const _ImgDot({required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: active ? 18 : 6,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : Colors.grey.shade400,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  final bool selected;

  const _ColorDot({required this.color, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 18,
      width: 18,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(
          color: selected ? AppColors.primary : Colors.transparent,
          width: 2,
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String text;
  final bool active;
  final VoidCallback onTap;

  const _TabPill({
    required this.text,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.softGrey,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w900,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _TabText extends StatelessWidget {
  final String text;
  final bool active;
  final VoidCallback onTap;

  const _TabText({
    required this.text,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(
          color: active ? AppColors.textPrimary : AppColors.textSecondary,
          fontWeight: active ? FontWeight.w900 : FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _QtyPill extends StatelessWidget {
  final ValueNotifier<int> qty;
  const _QtyPill({required this.qty});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ValueListenableBuilder<int>(
        valueListenable: qty,
        builder: (context, q, _) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _QtyBtn(
                icon: Icons.remove,
                onTap: () {
                  if (q > 1) qty.value = q - 1;
                },
              ),
              const SizedBox(width: 12),
              Text(
                "$q",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 12),
              _QtyBtn(
                icon: Icons.add,
                onTap: () => qty.value = q + 1,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 34,
        width: 34,
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}
