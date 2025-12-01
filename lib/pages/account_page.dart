import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:food_app/model/user_model.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  late TextEditingController _nameController;
  final ImagePicker _picker = ImagePicker();
  bool _isEditing = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final user = Provider.of<UserModel>(context, listen: false);
    _nameController = TextEditingController(text: user.name ?? "Khách hàng");
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      imageQuality: 85,
    );
    if (picked != null) {
      final file = File(picked.path);
      Provider.of<UserModel>(context, listen: false).updateAvatar(file);
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      Provider.of<UserModel>(context, listen: false).updateName(_nameController.text.trim());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Cập nhật hồ sơ thành công!"),
          backgroundColor: Colors.green.shade600,
        ),
      );
      setState(() => _isEditing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userModel = Provider.of<UserModel>(context);
    final avatarFile = userModel.avatarFile;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin tài khoản"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF2E7D32),
        actions: [
          TextButton.icon(
            onPressed: _isEditing ? _saveProfile : () => setState(() => _isEditing = true),
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            label: Text(_isEditing ? "Lưu" : "Sửa"),
            style: TextButton.styleFrom(foregroundColor: Colors.green.shade700),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 80,
                      backgroundImage: avatarFile != null
                          ? FileImage(avatarFile)
                          : const AssetImage("lib/images/avocado.png") as ImageProvider,
                    ),
                    if (_isEditing)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _pickAvatar,
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: Color(0xFF2E7D32),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.camera_alt, color: Colors.white, size: 24),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _nameController.text,
                style: GoogleFonts.notoSerif(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF2E7D32)),
              ),
              Text(userModel.email ?? "Chưa có email", style: TextStyle(color: Colors.grey[600])),

              const SizedBox(height: 50),

              TextFormField(
                controller: _nameController,
                enabled: _isEditing,
                validator: (v) => v!.trim().isEmpty ? "Vui lòng nhập tên" : null,
                decoration: InputDecoration(
                  labelText: "Họ và tên",
                  prefixIcon: Icon(Icons.person_outline, color: _isEditing ? const Color(0xFF2E7D32) : Colors.grey),
                  suffixIcon: _isEditing ? null : const Icon(Icons.lock, color: Colors.grey, size: 20),
                  filled: true,
                  fillColor: _isEditing ? const Color(0xFFF8FFF0) : Colors.grey.shade50,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFF2E7D32), width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              _buildReadOnlyField("Email", userModel.email ?? "Chưa cập nhật", Icons.email_outlined),
              const SizedBox(height: 16),
              _buildReadOnlyField("Số điện thoại", userModel.phone ?? "Chưa cập nhật", Icons.phone_outlined),

              if (_isEditing) const SizedBox(height: 40),
              if (_isEditing)
                OutlinedButton(
                  onPressed: () {
                    setState(() => _isEditing = false);
                    _nameController.text = userModel.name ?? "Khách hàng";
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade400),
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text("Hủy"),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(String label, String value, IconData icon) {
    return TextFormField(
      initialValue: value,
      enabled: false,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey.shade600),
        suffixIcon: const Icon(Icons.lock, color: Colors.grey, size: 20),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}