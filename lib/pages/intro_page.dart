import 'package:flutter/material.dart';
import 'package:food_app/model/user_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _loginKey = GlobalKey<FormState>();
  final _registerKey = GlobalKey<FormState>();

  // Controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  // Giả lập đăng nhập/đăng ký
  void _authenticate(bool isLogin) async {
    final form = isLogin ? _loginKey.currentState : _registerKey.currentState;
    if (form == null || !form.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1, milliseconds: 500));

    if (mounted) {
      // LẤY TÊN NGƯỜI DÙNG
      final name = isLogin ? "Khách hàng" : _nameController.text.trim();
      final email = _emailController.text.trim();
      final phone = _phoneController.text.trim();

      // LƯU VÀO USER MODEL
      Provider.of<UserModel>(context, listen: false).login(
        name: name.isEmpty ? "Khách hàng" : name,
        email: email,
        phone: phone,
      );

      Navigator.pushReplacementNamed(context, '/main');
    }
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FBEF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Logo + Tên app
              Image.asset('lib/images/avocado.png', height: 120),
              const SizedBox(height: 16),
              Text(
                "FreshMart",
                style: GoogleFonts.pacifico(
                  fontSize: 40,
                  color: const Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Sản phẩm sạch - Giao nhanh - Giá tốt",
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),

              const SizedBox(height: 40),

              // Tab Đăng nhập / Đăng ký
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TabBar(
                      controller: _tabController,
                      labelColor: const Color(0xFF2E7D32),
                      unselectedLabelColor: Colors.grey[600],
                      labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      indicatorColor: const Color(0xFF2E7D32),
                      tabs: const [
                        Tab(text: "Đăng nhập"),
                        Tab(text: "Đăng ký"),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: SizedBox(
                        height: 420,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            Form(key: _loginKey, child: _buildLoginForm()),
                            Form(key: _registerKey, child: _buildRegisterForm()),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              Text(
                "Bằng việc tiếp tục, bạn đồng ý với Điều khoản dịch vụ & Chính sách bảo mật",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== FORM LOGIN ====================
  Widget _buildLoginForm() => Column(
    children: [
      _inputField(_emailController, "Email hoặc số điện thoại", Icons.person_outline,
          validator: (v) => v!.trim().isEmpty ? "Vui lòng nhập thông tin" : null),
      const SizedBox(height: 16),
      _inputField(_passwordController, "Mật khẩu", Icons.lock_outline,
          obscureText: _obscurePassword,
          isPassword: true,
          validator: (v) => v!.length < 6 ? "Mật khẩu ít nhất 6 ký tự" : null),
      const SizedBox(height: 12),
      Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () {},
          child: const Text("Quên mật khẩu?", style: TextStyle(color: Color(0xFF2E7D32))),
        ),
      ),
      const SizedBox(height: 20),
      _actionButton("Đăng nhập", () => _authenticate(true)),
      const SizedBox(height: 16),
      const Text("Hoặc tiếp tục với"),
      const SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _socialButton(Icons.facebook, Colors.blue),
          const SizedBox(width: 16),
          _socialButton(Icons.g_mobiledata, Colors.red),
        ],
      ),
    ],
  );

  // ==================== FORM REGISTER ====================
  Widget _buildRegisterForm() => Column(
    children: [
      _inputField(_nameController, "Họ và tên", Icons.person_outline,
          validator: (v) => v!.trim().isEmpty ? "Vui lòng nhập họ tên" : null),
      const SizedBox(height: 16),
      _inputField(_phoneController, "Số điện thoại", Icons.phone_outlined,
          keyboardType: TextInputType.phone,
          validator: (v) => v!.length < 10 ? "Số điện thoại không hợp lệ" : null),
      const SizedBox(height: 16),
      _inputField(_emailController, "Email", Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (v) => !v!.contains("@") ? "Email không hợp lệ" : null),
      const SizedBox(height: 16),
      _inputField(_passwordController, "Mật khẩu (tối thiểu 6 ký tự)", Icons.lock_outline,
          obscureText: _obscurePassword,
          isPassword: true,
          validator: (v) => v!.length < 6 ? "Mật khẩu quá yếu" : null),
      const SizedBox(height: 24),
      _actionButton("Đăng ký ngay", () => _authenticate(false)),
    ],
  );

  // ==================== WIDGETS ====================
  Widget _inputField(
      TextEditingController controller,
      String hint,
      IconData icon, {
        bool obscureText = false,
        bool isPassword = false,
        TextInputType? keyboardType,
        String? Function(String?)? validator,
      }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[500]),
        prefixIcon: Icon(icon, color: const Color(0xFF2E7D32)),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        )
            : null,
        filled: true,
        fillColor: const Color(0xFFF8FFF0),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey[300]!, width: 1)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2)),
      ),
      validator: validator,
    );
  }

  Widget _actionButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: _isLoading
            ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
            : Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _socialButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)]),
      child: Icon(icon, color: color, size: 30),
    );
  }
}