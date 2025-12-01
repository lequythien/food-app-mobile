import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSending = false;

  final Color primaryGreen = const Color(0xFF2E7D32);

  // OPEN URL
  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Không thể mở: $url")),
      );
    }
  }

  void _callPhone() => _open("tel:0365142649");

  void _sendDirectEmail() => _open("mailto:support@freshmart.vn");

  void _openGoogleMapDirection() {
    const destination = "Xóm 11, TDP Tây Thành, Phường Hóa Châu, TP Huế";
    final googleMapUrl =
        "https://www.google.com/maps/dir/?api=1&destination=${Uri
        .encodeComponent(destination)}";
    _open(googleMapUrl);
  }

  // GỬI PHẢN HỒI
  Future<void> _sendFeedback() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSending = true);

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final msg = _messageController.text.trim();

    final uri = Uri(
      scheme: 'mailto',
      path: "support@freshmart.vn",
      queryParameters: {
        "subject": "Phản hồi khách hàng - $name",
        "body": "Tên: $name\nEmail: $email\n\nNội dung:\n$msg",
      },
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Đã mở ứng dụng email")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Không tìm thấy ứng dụng email!")),
      );
    }

    setState(() => _isSending = false);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      // APPBAR
      appBar: AppBar(
        title: const Text(
          "Liên hệ",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: primaryGreen,
        elevation: 0,
      ),

      // BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 28),
            _buildQuickActions(),
            const SizedBox(height: 35),
            _buildContactInfo(),
            const SizedBox(height: 32),
            _buildForm(),
            const SizedBox(height: 35),

            Center(
              child: Text("Phiên bản 1.0.0",
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET: HEADER
  Widget _buildHeader() {
    return Column(
      children: [
        Center(
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.support_agent_rounded,
                size: 70, color: primaryGreen),
          ),
        ),
        const SizedBox(height: 18),
        Center(
          child: Text(
            "FreshMart – Luôn sẵn sàng hỗ trợ bạn",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
        ),
      ],
    );
  }

  // QUICK BUTTONS
  Widget _buildQuickActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _quickButton(Icons.phone, "Gọi", _callPhone),
        _quickButton(Icons.email_rounded, "Email", _sendDirectEmail),
        _quickButton(
            Icons.pin_drop_rounded, "Chỉ đường", _openGoogleMapDirection),
      ],
    );
  }

  Widget _quickButton(IconData icon, String label, VoidCallback onTap) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(60),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: primaryGreen, size: 26),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }

  // CONTACT INFO BOX
  Widget _buildContactInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Thông tin liên hệ",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryGreen)),
          const SizedBox(height: 10),
          const Divider(),

          _infoRow(Icons.store, "Địa chỉ cửa hàng",
              "Xóm 11, TDP Tây Thành, Phường Hóa Châu, TP Huế"),
          _infoRow(Icons.phone, "Hotline", "0365 142 649"),
          _infoRow(Icons.email, "Email", "support@freshmart.vn"),
          _infoRow(Icons.access_time, "Giờ mở cửa",
              "7:00 - 21:00 (tất cả các ngày)"),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Icon(icon, color: primaryGreen, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700)),
                const SizedBox(height: 2),
                Text(value,
                    style:
                    TextStyle(fontSize: 14, color: Colors.grey.shade600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // form gửi phản hổi
  Widget _buildForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Gửi phản hồi cho chúng tôi",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            _modernTextField(
              controller: _nameController,
              hint: "Họ và tên",
              icon: Icons.person_outline,
              validator: (v) =>
              v!.trim().isEmpty
                  ? "Vui lòng nhập họ tên"
                  : null,
            ),
            const SizedBox(height: 16),

            _modernTextField(
              controller: _emailController,
              hint: "Email của bạn",
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (v!.trim().isEmpty) return "Vui lòng nhập email";
                if (!v.contains("@") || !v.contains("."))
                  return "Email không hợp lệ";
                return null;
              },
            ),
            const SizedBox(height: 16),

            _modernTextField(
              controller: _messageController,
              hint: "Nội dung phản hồi (ít nhất 10 ký tự)",
              icon: Icons.message_outlined,
              maxLines: 5,
              validator: (v) =>
              v!.trim().length < 10
                  ? "Nội dung quá ngắn"
                  : null,
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _isSending ? null : _sendFeedback,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Opacity(
                      opacity: _isSending ? 0 : 1,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "Gửi phản hồi",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.send, size: 20, color: Colors.white),
                        ],
                      ),
                    ),
                    if (_isSending)
                      const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

// textfield
  Widget _modernTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      cursorColor: primaryGreen,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.green.shade50,
        prefixIcon: Icon(icon, color: primaryGreen),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade600),
        contentPadding: const EdgeInsets.symmetric(
            horizontal: 20, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.green.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primaryGreen, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.red.shade400),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.red.shade600, width: 2),
        ),
      ),
    );
  }
}
