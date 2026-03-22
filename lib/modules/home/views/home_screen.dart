import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../routes/app_pages.dart';
import '../../product/widgets/product_card.dart';
import '../controllers/home_controller.dart';
import '../widgets/category_card.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _homeController = Get.find<HomeController>();
  final _scrollController = ScrollController();
  int _currentBannerIndex = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TechExpreso Clothing'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.toNamed(Routes.PRODUCTS),
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Get.toNamed(Routes.WISHLIST),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Get.toNamed(Routes.CART),
          ),
        ],
      ),
      body: Obx(() {
        if (_homeController.isLoading) {
          return const LoadingIndicator();
        }

        if (_homeController.errorMessage.isNotEmpty) {
          return Center(
            child: Text(
              _homeController.errorMessage,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => _homeController.fetchHomeData(),
          child: SingleChildScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBannerSlider(),
                const SizedBox(height: 24),
                _buildCategories(),
                const SizedBox(height: 24),
                _buildFeaturedProducts(),
                const SizedBox(height: 24),
                _buildNewArrivals(),
                const SizedBox(height: 24),
                _buildBestSellers(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              // Already on home
              break;
            case 1:
              Get.toNamed(Routes.PRODUCTS);
              break;
            case 2:
              Get.toNamed(Routes.CART);
              break;
            case 3:
              Get.toNamed(Routes.PROFILE);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            activeIcon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildBannerSlider() {
    return Obx(() {
      if (_homeController.banners.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 180,
              viewportFraction: 0.9,
              enlargeCenterPage: true,
              autoPlay: true,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentBannerIndex = index;
                });
                _homeController.trackBannerView(
                  _homeController.banners[index].id,
                );
              },
            ),
            items: _homeController.banners.map((banner) {
              return Builder(
                builder: (BuildContext context) {
                  return GestureDetector(
                    onTap: () {
                      _homeController.trackBannerClick(banner.id);
                      // Navigate based on banner link
                      if (banner.link.isNotEmpty) {
                        // Handle navigation based on link format
                      }
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey.shade200,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          children: [
                            CachedNetworkImage(
                              imageUrl: banner.image,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              errorWidget: (context, url, error) => const Icon(
                                Icons.error,
                                color: Colors.red,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: 0.7),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 16,
                              left: 16,
                              right: 16,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    banner.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (banner.description.isNotEmpty)
                                    Text(
                                      banner.description,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _homeController.banners.asMap().entries.map((entry) {
              return Container(
                width: 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentBannerIndex == entry.key
                      ? AppTheme.primaryColor
                      : Colors.grey.shade400,
                ),
              );
            }).toList(),
          ),
        ],
      );
    });
  }

  Widget _buildCategories() {
    return Obx(() {
      if (_homeController.categories.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        children: [
          SectionHeader(
            title: 'Categories',
            onViewAll: () => Get.toNamed(Routes.PRODUCTS),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _homeController.categories.length,
              itemBuilder: (context, index) {
                final category = _homeController.categories[index];
                return CategoryCard(
                  category: category,
                  onTap: () => Get.toNamed(
                    Routes.PRODUCTS,
                    arguments: {'categoryId': category.id},
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildFeaturedProducts() {
    return Obx(() {
      if (_homeController.featuredProducts.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        children: [
          SectionHeader(
            title: 'Featured Products',
            onViewAll: () => Get.toNamed(
              Routes.PRODUCTS,
              arguments: {'sort': 'featured'},
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _homeController.featuredProducts.length,
              itemBuilder: (context, index) {
                final product = _homeController.featuredProducts[index];
                return SizedBox(
                  width: 160,
                  child: ProductCard(
                    product: product,
                    onTap: () => Get.toNamed(
                      Routes.PRODUCT_DETAILS,
                      arguments: {'productId': product.id},
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildNewArrivals() {
    return Obx(() {
      if (_homeController.newArrivals.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        children: [
          SectionHeader(
            title: 'New Arrivals',
            onViewAll: () => Get.toNamed(
              Routes.PRODUCTS,
              arguments: {'sort': 'newest'},
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _homeController.newArrivals.length,
              itemBuilder: (context, index) {
                final product = _homeController.newArrivals[index];
                return SizedBox(
                  width: 160,
                  child: ProductCard(
                    product: product,
                    onTap: () => Get.toNamed(
                      Routes.PRODUCT_DETAILS,
                      arguments: {'productId': product.id},
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildBestSellers() {
    return Obx(() {
      if (_homeController.bestSellers.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        children: [
          SectionHeader(
            title: 'Best Sellers',
            onViewAll: () => Get.toNamed(
              Routes.PRODUCTS,
              arguments: {'sort': 'bestselling'},
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _homeController.bestSellers.length,
              itemBuilder: (context, index) {
                final product = _homeController.bestSellers[index];
                return SizedBox(
                  width: 160,
                  child: ProductCard(
                    product: product,
                    onTap: () => Get.toNamed(
                      Routes.PRODUCT_DETAILS,
                      arguments: {'productId': product.id},
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
