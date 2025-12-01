import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:food_app/model/cart_model.dart';

class ProductDetailPage extends StatefulWidget {
  final String itemName;
  final int itemPrice;
  final String imagePath;
  final Color color;

  const ProductDetailPage({
    super.key,
    required this.itemName,
    required this.itemPrice,
    required this.imagePath,
    required this.color,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context, listen: false);
    final formattedPrice = cartModel.formatPrice(widget.itemPrice);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Column(
        children: [
          // Ảnh sản phẩm
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Hero(
                tag: 'product-${widget.itemName}',
                child: Image.asset(
                  widget.imagePath,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // Phần trắng dưới cùng
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(30, 30, 30, 40),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          widget.itemName,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _buildQuantitySelector(),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Text(
                        formattedPrice,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.green[700],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "/ sản phẩm",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Mô tả sản phẩm
                  const Text(
                    "Sản phẩm tươi ngon, được giao trong ngày. Đảm bảo chất lượng 100% từ nông trại đến tay bạn.",
                    style: TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
                  ),

                  const Spacer(),

                  // Nút thêm vào giỏ hàng
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final index = cartModel.shopItems
                            .indexWhere((item) => item[0] == widget.itemName);

                        if (index != -1) {
                          // Thêm đúng số lượng người dùng chọn
                          for (int i = 0; i < quantity; i++) {
                            cartModel.addItemToCart(index);
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: [
                                  const Icon(Icons.check_circle, color: Colors.white),
                                  const SizedBox(width: 12),
                                  Text(
                                    "Đã thêm $quantity ${widget.itemName} vào giỏ hàng!",
                                    style: const TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                              backgroundColor: Colors.green[600],
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              duration: const Duration(milliseconds: 1500),
                            ),
                          );

                          Navigator.pop(context);
                        }
                      },
                      icon: const Icon(Icons.add_shopping_cart, size: 26),
                      label: Text(
                        quantity == 1
                            ? "Thêm vào giỏ hàng"
                            : "Thêm $quantity sản phẩm",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[600],
                        foregroundColor: Colors.white,
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Nút tăng/giảm số lượng đẹp, gọn, nằm bên phải tên sản phẩm
  Widget _buildQuantitySelector() {
    return Container(
      decoration: BoxDecoration(
        color: widget.color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: widget.color.withOpacity(0.4)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              if (quantity > 1) {
                setState(() => quantity--);
              }
            },
            icon: Icon(Icons.remove, size: 20, color: widget.color),
            splashRadius: 20,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '$quantity',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: widget.color,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() => quantity++);
            },
            icon: Icon(Icons.add, size: 20, color: widget.color),
            splashRadius: 20,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
        ],
      ),
    );
  }
}