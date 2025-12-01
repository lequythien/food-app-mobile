import 'package:flutter/material.dart';
import 'package:food_app/components/banner_slider.dart';
import 'package:food_app/components/category_section.dart';
import 'package:food_app/components/grocery_item_tile.dart';
import 'package:food_app/model/cart_model.dart';
import 'package:food_app/model/user_model.dart';
import 'package:food_app/pages/cart_page.dart';
import 'package:food_app/utils/search_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context, listen: false);
    final allItems = cartModel.shopItems;

    // Lọc sản phẩm theo từ khóa
    final List<List<dynamic>> filteredItems = _searchQuery.isEmpty
        ? allItems
        : allItems.where((item) {
      final name = item[0] as String;
      return SearchUtils.contains(name, _searchQuery);
    }).toList();

    // Danh sách danh mục hiển thị
    final Set<String> displayedCategories = _searchQuery.isEmpty
        ? cartModel.categories
        : filteredItems.map((item) => item[4] as String).toSet();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        child: const Icon(Icons.shopping_cart),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CartPage()),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 48),
                  Consumer<UserModel>(
                    builder: (context, userModel, child) {
                      final String greeting = userModel.isLoggedIn && userModel.name != null
                          ? "Chào ${userModel.name}!"
                          : "Chào buổi sáng,";

                      final String subtitle = userModel.isLoggedIn
                          ? "Hãy để chúng tôi giao hàng tươi ngon cho bạn!"
                          : "Hãy để chúng tôi giao hàng tươi ngon cho bạn";

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: Text(
                              greeting,
                              style: GoogleFonts.notoSerif(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF2E7D32),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: Text(
                              subtitle,
                              style: GoogleFonts.notoSerif(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                height: 1.1,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Thanh tìm kiếm
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: TextField(
                      controller: _searchController,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: "Tìm kiếm sản phẩm...",
                        hintStyle: TextStyle(color: Colors.grey[500]),
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                          },
                        )
                            : null,
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                          borderSide: BorderSide(color: Colors.green[400]!, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  const BannerSlider(),
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: Divider(thickness: 1),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // Không tìm thấy kết quả
            if (_searchQuery.isNotEmpty && filteredItems.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 80),
                  child: Column(
                    children: [
                      Icon(Icons.search_off, size: 90, color: Colors.grey[400]),
                      const SizedBox(height: 20),
                      Text(
                        "Không tìm thấy sản phẩm",
                        style: TextStyle(fontSize: 20, color: Colors.grey[700], fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      Text('"$_searchQuery "', style: TextStyle(fontSize: 16, color: Colors.grey[500])),
                      const SizedBox(height: 12),
                      Text("Thử tìm: Bơ, Chuối, Cam, Sữa, Coca...", style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                ),
              )
            else if (_searchQuery.isNotEmpty)
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      child: Text(
                        "Tìm thấy ${filteredItems.length} sản phẩm",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    _buildGrid(filteredItems),
                    const SizedBox(height: 32),
                  ],
                ),
              )
            else
              ...displayedCategories.map((category) {
                final itemsInCategory = filteredItems.where((item) => item[4] == category).toList();

                return SliverToBoxAdapter(
                  child: CategorySection(
                    category: category,
                    overrideItems: itemsInCategory.isNotEmpty
                        ? itemsInCategory
                        .map((e) => {
                      'name': e[0],
                      'price': e[1],
                      'image': e[2],
                      'color': e[3],
                      'category': e[4],
                    })
                        .toList()
                        : null,
                  ),
                );
              }),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(List<List<dynamic>> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.35,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GroceryItemTile(
          itemName: item[0] as String,
          itemPrice: item[1] as int,
          imagePath: item[2] as String,
          color: item[3] as Color,
        );
      },
    );
  }
}