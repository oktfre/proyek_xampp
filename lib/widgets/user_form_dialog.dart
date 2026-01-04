/*import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../utils/validators.dart';
import '../theme/colors.dart';

class UserFormDialog extends StatefulWidget {
  final UserModel? user;

  const UserFormDialog({super.key, this.user});

  @override
  State<UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends State<UserFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  UserRole _selectedRole = UserRole.cashier;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.user != null) {
      final u = widget.user!;
      _usernameController.text = u.username;
      _idController.text = u.userId;
      _nameController.text = u.name;
      _emailController.text = u.email;
      _phoneController.text = u.phone ?? '';
      _selectedRole = u.role;
    }
  }

  Future<void> _saveUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final authService = context.read<AuthService>();

    try {
      final isEdit = widget.user != null;

      final phone = _phoneController.text.trim();
      final passwordText = _passwordController.text.trim();

      // Jika edit, pakai password lama (karena tidak ada field password di form)
      // Jika create, wajib pakai password dari input
      final password = isEdit ? widget.user!.password : passwordText;

      final user = UserModel(
        id: widget.user?.id ?? '', // id kosong -> biar MockAPI generate
        username: _usernameController.text.trim(),
        userId: _idController.text.trim(),
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: phone.isEmpty ? null : phone,
        password: password,
        role: _selectedRole,
      );

      if (isEdit) {
        await authService.updateUser(user);
      } else {
        await authService.createUser(user, email: '');
      }

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.user != null;

    return AlertDialog(
      scrollable: true,
      title: Text(isEdit ? 'Edit User' : 'Tambah User Baru'),
      content: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Username
            TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
              validator: Validators.validateName,
            ),
            const SizedBox(height: 16),

            // ID / Nomor Pegawai
            TextFormField(
              controller: _idController,
              decoration: const InputDecoration(
                labelText: 'ID / Nomor Pegawai',
                border: OutlineInputBorder(),
              ),
              validator: Validators.validateName,
            ),
            const SizedBox(height: 16),

            // Nama Lengkap
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                border: OutlineInputBorder(),
              ),
              validator: Validators.validateName,
            ),
            const SizedBox(height: 16),

            // Email
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              readOnly: isEdit, // email tidak diubah saat edit
              validator: Validators.validateEmail,
            ),
            const SizedBox(height: 16),

            // Password hanya saat create
            if (!isEdit)
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: Validators.validatePassword,
              ),
            if (!isEdit) const SizedBox(height: 16),

            // Nomor telepon
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Nomor Telepon (opsional)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
              validator: Validators.validatePhone,
            ),
            const SizedBox(height: 16),

            // Role
            DropdownButtonFormField<UserRole>(
              initialValue: _selectedRole,
              decoration: const InputDecoration(
                labelText: 'Role',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: UserRole.superadmin,
                  child: Text('Superadmin'),
                ),
                DropdownMenuItem(
                  value: UserRole.admin,
                  child: Text('Administrator'),
                ),
                DropdownMenuItem(
                  value: UserRole.warehouse,
                  child: Text('Admin Gudang'),
                ),
                DropdownMenuItem(
                  value: UserRole.cashier,
                  child: Text('Kasir'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedRole = value);
                }
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _saveUser,
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(isEdit ? 'Update' : 'Simpan'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _idController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}*/