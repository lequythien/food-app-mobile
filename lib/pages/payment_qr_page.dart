import 'package:flutter/material.dart';
import 'package:food_app/pages/order_success_page.dart';
import 'package:food_app/model/cart_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'dart:math';

class PaymentQRPage extends StatelessWidget {
  final String totalAmount;

  const PaymentQRPage({super.key, required this.totalAmount});

  // Tạo mã đơn hàng ngẫu nhiên
  String _generateOrderCode() {
    final now = DateTime.now();
    final random = Random().nextInt(9999).toString().padLeft(4, '0');
    return "DH${now.day}${now.month}${now.year.toString().substring(2)}$random";
  }

  // Nội dung chuyển khoản (đúng chuẩn ngân hàng Việt Nam)
  String _generateVietQRContent({
    required String orderCode,
    required int amount,
  }) {
    return "FRESHMART|$amount|Thanh toan don $orderCode";
  }

  @override
  Widget build(BuildContext context) {
    final orderCode = _generateOrderCode();
    final amountText = totalAmount.replaceAll(RegExp(r'[^0-9]'), '');
    final amount = int.tryParse(amountText) ?? 0;

    final qrContent = _generateVietQRContent(
      orderCode: orderCode,
      amount: amount,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Thanh toán bằng QR"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // QR Code tự động sinh
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))
                ],
              ),
              child: QrImageView(
                data: qrContent,
                version: QrVersions.auto,
                size: 280,
                gapless: false,
                embeddedImage: const AssetImage('lib/images/logo.png'), // Tùy chọn: logo giữa QR
                embeddedImageStyle: QrEmbeddedImageStyle(size: const Size(60, 60)),
              ),
            ),

            const SizedBox(height: 32),

            // Tổng tiền
            Text(
              "Số tiền cần chuyển",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            const SizedBox(height: 8),
            Text(
              totalAmount,
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
                color: Colors.green[700],
              ),
            ),

            const SizedBox(height: 24),

            // Mã đơn hàng
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green),
              ),
              child: Column(
                children: [
                  const Text("Mã đơn hàng của bạn", style: TextStyle(fontSize: 14, color: Colors.black54)),
                  const SizedBox(height: 8),
                  Text(
                    orderCode,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Hướng dẫn
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "Hướng dẫn thanh toán",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    _step("1. Mở app ngân hàng (MB Bank, Vietcombank, BIDV, v.v.)"),
                    _step("2. Chọn Quét mã QR"),
                    _step("3. Hướng camera vào mã QR trên"),
                    _step("4. Kiểm tra số tiền và nội dung: $orderCode"),
                    _step("5. Nhấn Thanh toán → Hoàn tất"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Thông tin chuyển khoản thủ công
            ExpansionTile(
              title: const Text("Chuyển khoản thủ công"),
              children: [
                ListTile(title: Text("Ngân hàng", style: GoogleFonts.notoSerif(fontSize: 16)), trailing: Text("MB Bank", style: GoogleFonts.notoSerif(fontSize: 15))),
                ListTile(title: Text("Số TK", style: GoogleFonts.notoSerif(fontSize: 16)), trailing: Text("0365142649", style: GoogleFonts.notoSerif(fontSize: 15))),
                ListTile(title: Text("Chủ TK", style: GoogleFonts.notoSerif(fontSize: 16)), trailing: Text("LE QUY THIEN", style: GoogleFonts.notoSerif(fontSize: 15))),
                ListTile(
                  title: Text("Nội dung", style: GoogleFonts.notoSerif(fontSize: 16)),
                  trailing: SelectableText(orderCode, style: GoogleFonts.notoSerif(fontSize: 15)),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Nút xác nhận đã thanh toán
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle, size: 28, color: Colors.white),
                  label: const Text(
                    "Hoàn tất thanh toán",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[600],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    shadowColor: Colors.green[900],
                  ),
                  onPressed: () {
                    Provider.of<CartModel>(context, listen: false).clearCart();

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const OrderSuccessPage()),
                          (route) => false,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _step(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• ", style: TextStyle(fontSize: 18, color: Colors.blue[700])),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}