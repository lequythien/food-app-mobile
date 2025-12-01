import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'promotion_detail_page.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  final List<Map<String, dynamic>> promotions = const [
    {
      "id": 1,
      "title": "Mừng Đại Lễ 30/04 - 01/05 GIẢM 50% TOÀN BỘ ĐƠN HÀNG!",
      "subtitle": "Giảm ngay 100.000đ cho đơn từ 300.000đ",
      "image": "https://ksetup.vn/wp-content/uploads/2025/03/bach-hoa-xanh-8.jpg",
      "date": "2025-04-25",
      "isHot": true,
      "badge": "SIÊU HOT",
      "badgeColor": Colors.red,
    },
    {
      "id": 2,
      "title": "Mua 1 Tặng 1 Sting Dâu & Coca Cola",
      "subtitle": "Hôm nay 28/11 – Số lượng có hạn!",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-XuIhn5HIOr5v0yO-qzkLYDQcnzyqkt_TWA&s",
      "date": "2025-11-28",
      "isHot": true,
      "badge": "HÔM NAY",
      "badgeColor": Colors.orange,
    },
    {
      "id": 3,
      "title": "Freeship 0đ toàn quốc với đơn từ 150k",
      "subtitle": "Dành riêng cho khách hàng thân thiết",
      "image": "https://images.unsplash.com/photo-1625772299848-391b6a87d7b3?w=1200",
      "date": "2025-11-20",
      "isHot": false,
      "badge": "MIỄN PHÍ GIAO",
      "badgeColor": Colors.green,
    },
    {
      "id": 4,
      "title": "Combo Trái Cây Nhập Khẩu - Giảm 30%",
      "subtitle": "Táo Mỹ, Kiwi, Cherry Úc...",
      "image": "https://file.hstatic.net/1000301274/article/gdn03282024_trai_cay_900x600_131f72b20f7b429a82b873e7a3701159_grande.jpg",
      "date": "2025-11-15",
      "isHot": false,
    },
    {
      "id": 5,
      "title": "Tích điểm gấp đôi cuối tuần",
      "subtitle": "Mỗi 10k = 2 điểm",
      "image": "https://www.tondonga.com.vn/Data/Sites/1/media/06-tin-tuc/01_2023/uu-dai-thang-6/1600x900.png",
      "date": "2025-11-27",
      "isHot": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          "Tin tức & Khuyến mãi",
          style: GoogleFonts.notoSerif(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: promotions.length,
        itemBuilder: (context, index) {
          final promo = promotions[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 400),
                  pageBuilder: (_, __, ___) => PromotionDetailPage(promotion: promo),
                  transitionsBuilder: (_, animation, __, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    // Ảnh banner full
                    CachedNetworkImage(
                      imageUrl: promo['image'],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(
                        color: Colors.grey[200],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (_, __, ___) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported, size: 50),
                      ),
                    ),

                    // Gradient mờ phía dưới
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 180,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.7),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Badge HOT
                    if (promo['badge'] != null)
                      Positioned(
                        top: 16,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: promo['badgeColor'],
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(color: Colors.black26, blurRadius: 6),
                            ],
                          ),
                          child: Text(
                            promo['badge'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),

                    // Tiêu đề + phụ đề
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            promo['title'],
                            style: GoogleFonts.notoSerif(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                              shadows: const [
                                Shadow(
                                  blurRadius: 10,
                                  color: Colors.black54,
                                  offset: Offset(1, 1),
                                ),
                              ],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            promo['subtitle'],
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.95),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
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
      ),
    );
  }
}