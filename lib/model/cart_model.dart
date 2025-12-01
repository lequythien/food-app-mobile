import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CartItem {
  final String name;
  final int price;
  final String imagePath;
  final Color color;
  int quantity;

  CartItem({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.color,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'price': price,
    'imagePath': imagePath,
    'color': color.value,
    'quantity': quantity,
  };

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    name: json['name'],
    price: json['price'],
    imagePath: json['imagePath'],
    color: Color(json['color']),
    quantity: json['quantity'],
  );
}

class CartModel extends ChangeNotifier {
  final List<List<dynamic>> _shopItems = [
    // [name, price, imagePath, color, category]
    ["Bơ", 10000, "lib/images/avocado.png", Colors.green, "Trái cây"],
    ["Chuối", 35000, "lib/images/banana.png", Colors.yellow, "Trái cây"],
    ["Cam Sành", 20000, "lib/images/orange.png", Colors.orange, "Trái cây"],
    ["Táo", 45000, "lib/images/apple.png", Colors.red, "Trái cây"],
    ["Cà rốt", 15000, "lib/images/carrot.png", Colors.orange, "Rau củ"],
    ["Nước Suối", 8000, "lib/images/water.png", Colors.blue, "Đồ uống"],
    ["Coca Cola", 12000, "lib/images/coca.png", Colors.black87, "Đồ uống"],
    ["Sting Dâu", 10000, "lib/images/sting.png", Colors.red, "Đồ uống"],
  ];

  List<List<dynamic>> get shopItems => _shopItems;

  List<Map<String, dynamic>> getItemsByCategory(String category) {
    return _shopItems
        .where((item) => item[4] == category)
        .map((item) => {
      'name': item[0],
      'price': item[1],
      'image': item[2],
      'color': item[3],
      'category': item[4],
    })
        .toList();
  }

  Set<String> get categories => _shopItems.map((item) => item[4] as String).toSet();

  List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  CartModel() {
    _loadCart();
  }

  String formatPrice(int price) {
    final formatter = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    return formatter.format(price);
  }

  void addItemToCart(int index) {
    final item = _shopItems[index];
    final existingIndex = _cartItems.indexWhere((cartItem) => cartItem.name == item[0]);

    if (existingIndex != -1) {
      _cartItems[existingIndex].quantity++;
    } else {
      _cartItems.add(CartItem(
        name: item[0] as String,
        price: item[1] as int,
        imagePath: item[2] as String,
        color: item[3] as Color,
      ));
    }
    _saveCart();
    notifyListeners();
  }

  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    _saveCart();
    notifyListeners();
  }

  void updateQuantity(int index, int quantity) {
    if (quantity <= 0) {
      removeItemFromCart(index);
    } else {
      _cartItems[index].quantity = quantity;
      _saveCart();
      notifyListeners();
    }
  }

  String calculateTotal() {
    int total = 0;
    for (var item in _cartItems) {
      total += item.price * item.quantity;
    }
    return formatPrice(total);
  }

  // Lưu giỏ hàng
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = _cartItems.map((item) => item.toJson()).toList();
    prefs.setString('cart', jsonEncode(cartJson));
  }

  // Load giỏ hàng khi khởi động
  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString('cart');
    if (cartString != null) {
      final List<dynamic> cartJson = jsonDecode(cartString);
      _cartItems = cartJson.map((json) => CartItem.fromJson(json)).toList();
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    _saveCart();
    notifyListeners();
  }
}