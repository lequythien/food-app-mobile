import 'package:flutter/material.dart';
import 'package:food_app/model/cart_model.dart';
import 'package:food_app/pages/payment_qr_page.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Xác nhận đơn hàng"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Consumer<CartModel>(
        builder: (context, value, child) {
          final total = value.calculateTotal();

          return Column(
            children: [
              // Danh sách sản phẩm
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: value.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = value.cartItems[index];
                    return Card(
                      child: ListTile(
                        leading: Image.asset(item.imagePath, width: 50),
                        title: Text(item.name),
                        subtitle: Text("${value.formatPrice(item.price)} x ${item.quantity}"),
                        trailing: Text(
                          value.formatPrice(item.price * item.quantity),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Tổng tiền + nút thanh toán
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Tổng cộng", style: GoogleFonts.notoSerif(fontSize: 20)),
                        Text(total, style: GoogleFonts.notoSerif(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green[700])),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[700],
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PaymentQRPage(totalAmount: value.calculateTotal()),
                            ),
                          );
                        },
                        child: const Text("Tiến hành thanh toán", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}