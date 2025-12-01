import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:food_app/components/grocery_item_tile.dart';
import 'package:provider/provider.dart';
import 'package:food_app/model/cart_model.dart';

class CategorySection extends StatelessWidget {
  final String category;
  final List<Map<String, dynamic>>? overrideItems;

  const CategorySection({super.key, required this.category, this.overrideItems});

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context, listen: false);
    final categoryItems = overrideItems ?? cartModel.getItemsByCategory(category);

    if (categoryItems.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
          child: Text(
            category,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),

        AnimationLimiter(
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1 / 1.35,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            itemCount: categoryItems.length,
            itemBuilder: (context, index) {
              final item = categoryItems[index];

              return AnimationConfiguration.staggeredGrid(
                position: index,
                duration: const Duration(milliseconds: 375),
                columnCount: 2,
                child: ScaleAnimation(
                  scale: 0.9,
                  child: FadeInAnimation(
                    child: GroceryItemTile(
                      itemName: item['name'] as String,
                      itemPrice: item['price'] as int,
                      imagePath: item['image'] as String,
                      color: item['color'] as Color,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 24),
      ],
    );
  }
}