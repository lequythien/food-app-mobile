import 'package:flutter/foundation.dart';
import 'dart:io';

class UserModel extends ChangeNotifier {
  String? _name;
  String? _email;
  String? _phone;
  File? _avatarFile; // Thêm avatar

  String? get name => _name;
  String? get email => _email;
  String? get phone => _phone;
  File? get avatarFile => _avatarFile; // Getter

  bool get isLoggedIn => _name != null;

  void login({
    required String name,
    String? email,
    String? phone,
    File? avatarFile, // Nhận avatar khi login/cập nhật
  }) {
    _name = name;
    _email = email;
    _phone = phone;
    _avatarFile = avatarFile; // Cập nhật avatar
    notifyListeners();
  }

  void logout() {
    _name = null;
    _email = null;
    _phone = null;
    _avatarFile = null;
    notifyListeners();
  }

  // Hàm riêng để cập nhật avatar (dùng trong AccountPage)
  void updateAvatar(File? newAvatar) {
    _avatarFile = newAvatar;
    notifyListeners();
  }

  // Hàm cập nhật tên
  void updateName(String newName) {
    _name = newName.isEmpty ? "Khách hàng" : newName;
    notifyListeners();
  }
}