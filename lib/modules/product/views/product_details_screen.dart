import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/review_model.dart';
import '../../../routes/app_pages.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/views/cart_screen.dart';
import '../../wishlist/controllers/wishlist_controller.dart';
import '../controllers/product_controller.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> with SingleTickerProviderStateMixin {
  final _productController = Get.find<ProductController>();
  final _cartController = Get.find<CartController>();
  final _wishlistController = Get.find<WishlistController>();
  
  int _currentImageIndex = 0;
  String _selectedSize = '';
  String _selectedColor = '';
  int _quantity = 1;
  
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    
    // Initialize tab controller with 3 tabs
    _tabController = TabController(length:                                                                                                                                                                                                                                                                                                                                                                                       3, vsync: this);
    
    // Add listener to tab controller to fetch reviews when the reviews tab is selected
    _tabController.addListener(_handleTabSelection);
    
    if (Get.arguments != null && Get.arguments['productId'] != null) {
      final productId = Get.arguments['productId'];
      _productController.fetchProductDetails(productId);
      // Fetch reviews after a short delay to ensure product is loaded first
      Future.delayed(const Duration(milliseconds: 500), () {
        _productController.fetchProductReviews(productId);
      });
    }
  }
  
  void _handleTabSelection() {
    // When the reviews tab is selected, refresh the reviews
    if (_tabController.index == 2 && _productController.selectedProduct.value != null) {
      _productController.fetchProductReviews(_productController.selectedProduct.value!.id);
    }
  }
  
  @override
  void dispose() {                                                                                                                  
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _addToCart() async {
    debugPrint('Add to Cart button pressed');
    final product = _productController.selectedProduct.value;
    
    if (product == null) {
      Get.snackbar(
        'Error',
        'Product not found',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_selectedSize.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a size',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_selectedColor.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a color',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    
    // Show loading indicator
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );

    try {
      final success = await _cartController.addToCart(
        product: product,
        quantity: _quantity,
        size: _selectedSize,
        color: _selectedColor,
      );
      
      // Close loading dialog
      Get.back();
      
      if (success) {
        Get.snackbar(
          'Success',
          'Product added to cart',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
        
        // Force refresh cart data
        await _cartController.fetchCart();
      }
    } catch (e) {
      // Close loading dialog if there's an exception
      Get.back();
      debugPrint('Error adding to cart: $e');
      Get.snackbar(
        'Error',
        'Failed to add product to cart: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _buyNow() async {
    debugPrint('Buy Now button pressed');
    final product = _productController.selectedProduct.value;
    
    if (product == null) {
      Get.snackbar(
        'Error',
        'Product not found',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_selectedSize.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a size',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_selectedColor.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a color',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    
    // Show loading indicator
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );
    
    try {
      // Add to cart
      final success = await _cartController.addToCart(
        product: product,
        quantity: _quantity,
        size: _selectedSize,
        color: _selectedColor,
      );
      
      // Close loading dialog
      Get.back();
      
      if (success) {
        debugPrint('Navigating to cart screen');
        // Force refresh cart data before navigating
        await _cartController.fetchCart();
        
        // Navigate to cart using direct navigation instead of named route
        // This can help if there are issues with the named route
        Get.to(() => const CartScreen());
      }
    } catch (e) {
      // Close loading dialog if there's an exception
      Get.back();
      debugPrint('Error in buy now: $e');
      Get.snackbar(
        'Error',
        'Failed to process buy now: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void _toggleWishlist() {
    final product = _productController.selectedProduct.value;
    
    if (product != null) {
      _wishlistController.toggleWishlist(product.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Get.toNamed(Routes.CART),
          ),
        ],
      ),
      body: Obx(() {
        if (_productController.isLoading) {
          return const LoadingIndicator();
        }

        final product = _productController.selectedProduct.value;
        if (product == null) {
          return const Center(
            child: Text('Product not found'),
          );
        }

        // Initialize selected size and color if not already set
        if (_selectedSize.isEmpty && product.sizes.isNotEmpty) {
          _selectedSize = product.sizes.first;
        }
        
        if (_selectedColor.isEmpty && product.colors.isNotEmpty) {
          _selectedColor = product.colors.first;
        }

        return Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildImageCarousel(product.images),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildProductHeader(product.name, product.brand),
                        const SizedBox(height: 8),
                        _buildPriceSection(
                          product.price,
                          product.discountedPrice,
                          product.discount,
                        ),
                        const SizedBox(height: 16),
                        _buildRatingSection(
                          product.rating,
                          product.reviewCount,
                        ),
                        const SizedBox(height: 24),
                        // Force display of size selector even if sizes list is empty
                        _buildSizeSelector(product.sizes.isEmpty ? ['S', 'M', 'L', 'XL'] : product.sizes),
                        const SizedBox(height: 24),
                        // Force display of color selector even if colors list is empty
                        _buildColorSelector(product.colors.isEmpty ? ['Black', 'White', 'Blue', 'Red'] : product.colors),
                        const SizedBox(height: 24),
                        _buildQuantitySelector(),
                        const SizedBox(height: 24),
                        _buildProductTabs(product),
                        const SizedBox(height: 100), // Space for bottom buttons
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _buildBottomButtons(),
          ],
        );
      }),
    );
  }

  Widget _buildImageCarousel(List<ProductImage> images) {
    return Stack(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 300,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            onPageChanged: (index, reason) {
              setState(() {
                _currentImageIndex = index;
              });
            },
          ),
          items: images.isEmpty
              ? [
                  Container(
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        size: 50,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ]
              : images.map((image) {
                  return Builder(
                    builder: (BuildContext context) {
                      return CachedNetworkImage(
                        imageUrl: image.url,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        placeholder: (context, url) => Container(
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: Icon(
                              Icons.error,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
        ),
        Positioned(
          bottom: 16,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: images.asMap().entries.map((entry) {
              return Container(
                width: 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentImageIndex == entry.key
                      ? AppTheme.primaryColor
                      : Colors.white,
                ),
              );
            }).toList(),
          ),
        ),
        Positioned(
          top: 16,
          right: 16,
          child: Obx(() {
            final product = _productController.selectedProduct.value;
            final isInWishlist = product != null &&
                _wishlistController.isProductInWishlist(product.id);

            return GestureDetector(
              onTap: _toggleWishlist,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  isInWishlist ? Icons.favorite : Icons.favorite_border,
                  color: isInWishlist ? Colors.red : Colors.grey,
                  size: 24,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildProductHeader(String name, String brand) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          brand,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.primaryColor,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ],
    );
  }

  Widget _buildPriceSection(double price, double discountedPrice, int discount) {
    return Row(
      children: [
        Text(
          '₹${discountedPrice.toStringAsFixed(0)}',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
        ),
        const SizedBox(width: 8),
        if (discount > 0) ...[
          Text(
            '₹${price.toStringAsFixed(0)}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppTheme.secondaryColor,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              '$discount% OFF',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRatingSection(double rating, int reviewCount) {
    return Row(
      children: [
        RatingBar.builder(
          initialRating: rating,
          minRating: 0,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemSize: 20,
          ignoreGestures: true,
          itemBuilder: (context, _) => const Icon(
            Icons.star,
            color: Colors.amber,
          ),
          onRatingUpdate: (_) {},
        ),
        const SizedBox(width: 8),
        Text(
          '$rating ($reviewCount reviews)',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildSizeSelector(List<String> sizes) {
    debugPrint('Building size selector with sizes: $sizes');
    if (sizes.isEmpty) {
      debugPrint('No sizes available for this product');
      return const SizedBox.shrink(); // Don't show the section if no sizes
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Select Size',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () {
                // Show size guide
              },
              child: const Text('Size Guide'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: sizes.map((size) {
            final isSelected = _selectedSize == size;
            
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedSize = size;
                });
              },
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryColor : Colors.white,
                  border: Border.all(
                    color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    size,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildColorSelector(List<String> colors) {
    debugPrint('Building color selector with colors: $colors');
    if (colors.isEmpty) {
      debugPrint('No colors available for this product');
      return const SizedBox.shrink(); // Don't show the section if no colors
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Color',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: colors.map((color) {
            final isSelected = _selectedColor == color;
            
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedColor = color;
                });
              },
              child: Container(
                width: 80,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryColor.withValues(alpha: 0.1) : Colors.white,
                  border: Border.all(
                    color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    color.capitalize!,
                    style: TextStyle(
                      color: isSelected ? AppTheme.primaryColor : Colors.black,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildQuantitySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quantity',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildQuantityButton(
              icon: Icons.remove,
              onTap: () {
                if (_quantity > 1) {
                  setState(() {
                    _quantity--;
                  });
                }
              },
            ),
            Container(
              width: 50,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Center(
                child: Text(
                  '$_quantity',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            _buildQuantityButton(
              icon: Icons.add,
              onTap: () {
                setState(() {
                  _quantity++;
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Icon(icon),
      ),
    );
  }

  Widget _buildProductTabs(Product product) {
    return Column(
      children: [
        // Tab Bar
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.grey.shade300),
            ),
          ),
          child: TabBar(
            controller: _tabController,
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppTheme.primaryColor,
            tabs: const [
              Tab(text: 'Description'),
              Tab(text: 'Specifications'),
              Tab(text: 'Reviews'),
            ],
          ),
        ),
        
        // Tab content
        SizedBox(
          height: 300, // Fixed height for tab content
          child: TabBarView(
            controller: _tabController,
            children: [
              // Description tab
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Text(
                  product.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              
              // Specifications tab
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('Material', product.material),
                    _buildInfoRow('Gender', product.gender.capitalize!),
                    _buildInfoRow('Category', product.category.name),
                    _buildInfoRow('Brand', product.brand),
                    if (product.specifications.isNotEmpty) ...
                      product.specifications.map((spec) => 
                        _buildInfoRow(spec.name, spec.value)
                      ).toList(),
                  ],
                ),
              ),
              
              // Reviews tab
              _buildReviewsTab(product.id),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildReviewsTab(String productId) {
    
    return Obx(() {
      if (_productController.isLoadingReviews.value) {
        return const Center(child: CircularProgressIndicator());
      }
      
      final reviews = _productController.productReviews;
      debugPrint('Building reviews tab with ${reviews.length} reviews');
      
      if (reviews.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.rate_review_outlined, size: 48, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'No reviews yet',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  // Show review dialog
                  _showAddReviewDialog(productId);
                },
                child: const Text('Be the first to review'),
              ),
            ],
          ),
        );
      }
      
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: reviews.length + 1, // +1 for the add review button
        itemBuilder: (context, index) {
          if (index == 0) {
            // Add review button at the top
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ElevatedButton(
                onPressed: () {
                  // Show review dialog
                  _showAddReviewDialog(productId);
                },
                child: const Text('Write a Review'),
              ),
            );
          }
          
          final review = reviews[index - 1];
          return _buildReviewItem(review);
        },
      );
    });
  }
  
  Widget _buildReviewItem(Review review) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  review.userName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  review.createdAt.toString().substring(0, 10),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            RatingBar.builder(
              initialRating: review.rating.toDouble(),
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemSize: 16,
              ignoreGestures: true,
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (_) {},
            ),
            const SizedBox(height: 8),
            Text(review.comment),
          ],
        ),
      ),
    );
  }
  
  void _showAddReviewDialog(String productId) {
    final ratingController = RxDouble(5.0);
    final commentController = TextEditingController();
    
    Get.dialog(
      AlertDialog(
        title: const Text('Write a Review'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Rating'),
            const SizedBox(height: 8),
            Obx(() => RatingBar.builder(
              initialRating: ratingController.value,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (rating) {
                ratingController.value = rating;
              },
            )),
            const SizedBox(height: 16),
            const Text('Comment'),
            const SizedBox(height: 8),
            TextField(
              controller: commentController,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Write your review here...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (commentController.text.isNotEmpty) {
                // Submit review
                _productController.addReview(
                  productId: productId,
                  rating: ratingController.value.toInt(),
                  comment: commentController.text,
                ).then((_) => Get.back());
              } else {
                Get.snackbar(
                  'Error',
                  'Please write a comment',
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: CustomButton(
                text: 'Add to Cart',
                onPressed: _addToCart,
                type: ButtonType.outline,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomButton(
                text: 'Buy Now',
                onPressed: _buyNow,
                type: ButtonType.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
