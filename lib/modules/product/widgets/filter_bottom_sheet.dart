import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_button.dart';
import '../controllers/product_controller.dart';

class FilterBottomSheet extends StatefulWidget {
  final ProductController controller;
  final VoidCallback onApplyFilters;

  const FilterBottomSheet({
    Key? key,
    required this.controller,
    required this.onApplyFilters,
  }) : super(key: key);

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late RangeValues _priceRange;
  late List<String> _selectedColors;
  late List<String> _selectedSizes;
  late String _selectedSort;

  @override
  void initState() {
    super.initState();
    _priceRange = RangeValues(
      widget.controller.minPrice.value,
      widget.controller.maxPrice.value,
    );
    _selectedColors = List.from(widget.controller.selectedColors);
    _selectedSizes = List.from(widget.controller.selectedSizes);
    _selectedSort = widget.controller.selectedSort.value;
  }

  void _applyFilters() {
    widget.controller.minPrice.value = _priceRange.start;
    widget.controller.maxPrice.value = _priceRange.end;
    widget.controller.selectedColors.value = _selectedColors;
    widget.controller.selectedSizes.value = _selectedSizes;
    widget.controller.selectedSort.value = _selectedSort;
    widget.onApplyFilters();
  }

  void _resetFilters() {
    setState(() {
      _priceRange = const RangeValues(0, 10000);
      _selectedColors = [];
      _selectedSizes = [];
      _selectedSort = 'newest';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: MediaQuery.of(context).size.height * 0.75,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSortSection(),
                  const Divider(height: 32),
                  _buildPriceRangeSection(),
                  const Divider(height: 32),
                  _buildColorsSection(),
                  const Divider(height: 32),
                  _buildSizesSection(),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Filter Products',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Get.back(),
        ),
      ],
    );
  }

  Widget _buildSortSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sort By',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildSortChip('newest', 'Newest'),
            _buildSortChip('price_asc', 'Price: Low to High'),
            _buildSortChip('price_desc', 'Price: High to Low'),
            _buildSortChip('popularity', 'Popularity'),
            _buildSortChip('rating', 'Rating'),
          ],
        ),
      ],
    );
  }

  Widget _buildSortChip(String value, String label) {
    final isSelected = _selectedSort == value;
    
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        setState(() {
          _selectedSort = value;
        });
      },
      backgroundColor: Colors.white,
      selectedColor: AppTheme.primaryColor.withValues(alpha: 0.2),
      checkmarkColor: AppTheme.primaryColor,
      labelStyle: TextStyle(
        color: isSelected ? AppTheme.primaryColor : Colors.black,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildPriceRangeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Price Range',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        RangeSlider(
          values: _priceRange,
          min: 0,
          max: 10000,
          divisions: 100,
          labels: RangeLabels(
            '₹${_priceRange.start.round()}',
            '₹${_priceRange.end.round()}',
          ),
          onChanged: (values) {
            setState(() {
              _priceRange = values;
            });
          },
          activeColor: AppTheme.primaryColor,
          inactiveColor: Colors.grey.shade300,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('₹${_priceRange.start.round()}'),
              Text('₹${_priceRange.end.round()}'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildColorsSection() {
    // Common clothing colors
    final colors = [
      {'name': 'Black', 'value': 'black'},
      {'name': 'White', 'value': 'white'},
      {'name': 'Red', 'value': 'red'},
      {'name': 'Blue', 'value': 'blue'},
      {'name': 'Green', 'value': 'green'},
      {'name': 'Yellow', 'value': 'yellow'},
      {'name': 'Pink', 'value': 'pink'},
      {'name': 'Purple', 'value': 'purple'},
      {'name': 'Orange', 'value': 'orange'},
      {'name': 'Grey', 'value': 'grey'},
      {'name': 'Brown', 'value': 'brown'},
      {'name': 'Navy', 'value': 'navy'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Colors',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: colors.map((color) {
            final isSelected = _selectedColors.contains(color['value']);
            
            return FilterChip(
              label: Text(color['name']!),
              selected: isSelected,
              onSelected: (_) {
                setState(() {
                  if (isSelected) {
                    _selectedColors.remove(color['value']);
                  } else {
                    _selectedColors.add(color['value']!);
                  }
                });
              },
              backgroundColor: Colors.white,
              selectedColor: AppTheme.primaryColor.withValues(alpha: 0.2),
              checkmarkColor: AppTheme.primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primaryColor : Colors.black,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSizesSection() {
    // Common clothing sizes
    final sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL', '3XL'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sizes',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: sizes.map((size) {
            final isSelected = _selectedSizes.contains(size);
            
            return FilterChip(
              label: Text(size),
              selected: isSelected,
              onSelected: (_) {
                setState(() {
                  if (isSelected) {
                    _selectedSizes.remove(size);
                  } else {
                    _selectedSizes.add(size);
                  }
                });
              },
              backgroundColor: Colors.white,
              selectedColor: AppTheme.primaryColor.withValues(alpha: 0.2),
              checkmarkColor: AppTheme.primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primaryColor : Colors.black,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            text: 'Reset',
            onPressed: _resetFilters,
            type: ButtonType.outline,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CustomButton(
            text: 'Apply',
            onPressed: _applyFilters,
            type: ButtonType.primary,
          ),
        ),
      ],
    );
  }
}
