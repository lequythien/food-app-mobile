import 'package:flutter/material.dart';
import 'package:food_app/main.dart';
import 'package:food_app/model/cart_model.dart';
import 'package:provider/provider.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 120, color: Colors.green),
            const SizedBox(height: 30),
            Text(
              "Đặt hàng thành công!",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.green[700]),
            ),
            const SizedBox(height: 12),
            const Text(
              "Cảm ơn bạn đã tin tưởng FreshMart",
              style: TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 50),
            ElevatedButton.icon(
              onPressed: () {
                // Xóa giỏ hàng
                Provider.of<CartModel>(context, listen: false).clearCart();

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MainScreen()),
                      (route) => false,
                );
              },
              icon: const Icon(Icons.home, color: Colors.white, size: 20),
              label: const Text(
                "Về trang chủ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[600],
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}