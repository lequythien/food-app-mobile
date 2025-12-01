import 'package:flutter/material.dart';
import 'package:food_app/pages/app_state.dart';
import 'package:provider/provider.dart';
import 'package:food_app/model/cart_model.dart';
import 'package:food_app/model/user_model.dart';
import 'package:food_app/pages/account_page.dart';
import 'package:food_app/pages/intro_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  void _logout(BuildContext context) {
    Provider.of<UserModel>(context, listen: false).logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const IntroPage()),
          (route) => false,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Đã đăng xuất!"), backgroundColor: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final userModel = Provider.of<UserModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Cài đặt")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Thông tin người dùng
          ListTile(
            leading: CircleAvatar(
              radius: 26,
              backgroundImage: userModel.avatarFile != null
                  ? FileImage(userModel.avatarFile!)
                  : const AssetImage("lib/images/avocado.png") as ImageProvider,
              backgroundColor: Colors.green.shade50,
            ),
            title: Text(userModel.name ?? "Khách hàng", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(userModel.email ?? "Chưa đăng nhập"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountPage())),
          ),
          const Divider(),

          // Thông báo
          SwitchListTile(
            secondary: const Icon(Icons.notifications, color: Colors.green),
            title: const Text("Thông báo"),
            value: appState.notificationsEnabled,
            onChanged: (value) => appState.toggleNotifications(),
          ),
          const Divider(),

          // Ngôn ngữ
          ListTile(
            leading: const Icon(Icons.language, color: Colors.green),
            title: const Text("Ngôn ngữ"),
            subtitle: Text(appState.locale.languageCode == 'vi' ? "Tiếng Việt" : "English"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showLanguageDialog(context, appState),
          ),
          const Divider(),

          // Xóa giỏ hàng
          ListTile(
            leading: const Icon(Icons.cleaning_services_outlined, color: Colors.orange),
            title: const Text("Xóa giỏ hàng"),
            onTap: () {
              Provider.of<CartModel>(context, listen: false).clearCart();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Đã xóa giỏ hàng thành công!")),
              );
            },
          ),
          const Divider(),

          // Về ứng dụng
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("Về ứng dụng"),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: "FreshMart",
              applicationVersion: "1.0.0",
              applicationIcon: Image.asset("lib/images/avocado.png", width: 60),
              children: const [Text("Ứng dụng giao thực phẩm tươi ngon mỗi ngày")],
            ),
          ),
          const Divider(),

          // Đăng xuất
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Đăng xuất", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            onTap: () => _showLogoutDialog(context),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppState appState) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Chọn ngôn ngữ"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile(
              title: const Text("Tiếng Việt"),
              value: 'vi',
              groupValue: appState.locale.languageCode,
              onChanged: (val) {
                appState.setLocale('vi');
                Navigator.pop(ctx);
              },
            ),
            RadioListTile(
              title: const Text("English"),
              value: 'en',
              groupValue: appState.locale.languageCode,
              onChanged: (val) {
                appState.setLocale('en');
                Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Đăng xuất"),
        content: const Text("Bạn có chắc muốn đăng xuất?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);
              _logout(context);
            },
            child: const Text("Đăng xuất", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}