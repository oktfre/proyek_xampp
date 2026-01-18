import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';

class BaseUserPage extends StatefulWidget {
  final String title;
  final String role;

  const BaseUserPage({
    super.key,
    required this.title,
    required this.role,
  });

  @override
  State<BaseUserPage> createState() => _BaseUserPageState();
}

class _BaseUserPageState extends State<BaseUserPage> {
  String _search = '';

  @override
  void initState() {
    super.initState();
    context.read<UserProvider>().fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    final users = provider
        .usersByRole(widget.role)
        .where((u) =>
            u['username'].toLowerCase().contains(_search) ||
            u['name'].toLowerCase().contains(_search))
        .toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Cari username atau nama',
              border: OutlineInputBorder(),
            ),
            onChanged: (val) {
              setState(() => _search = val.toLowerCase());
            },
          ),
          const SizedBox(height: 16),
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => _showAddDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Tambah Akun'),
          ),
          const SizedBox(height: 16),
          provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : Expanded(
                  child: ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (_, i) {
                      final user = users[i];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.person),
                          title: Text(user['name']),
                          subtitle: Text(user['username']),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _showEditDialog(context, user),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _confirmDelete(context, user),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final username = TextEditingController();
    final password = TextEditingController();
    final name = TextEditingController();
    final userid = TextEditingController();
    final email = TextEditingController();
    final phone = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Tambah Akun'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: username,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: password,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: phone,
              decoration: const InputDecoration(labelText: 'Telepon'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: userid,
              decoration: const InputDecoration(labelText: 'User ID'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              await context.read<UserProvider>().addUser({
                'username': username.text,
                'name': name.text,
                'password': password.text,
                'role': widget.role,
                'accessLevel': widget.role == 'admin'
                    ? 2
                    : widget.role == 'warehouse'
                        ? 3
                        : 4,
                'user_id': userid.text,
                'email': email.text,
                'phone': phone.text,
              });
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, Map<String, dynamic> user) {
    final username = TextEditingController(text: user['username']);
    final name = TextEditingController(text: user['name']);
    final password = TextEditingController();
    final userid = TextEditingController(text: user['user_id']);
    final email = TextEditingController(text: user['email']);
    final phone = TextEditingController(text: user['phone']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Akun'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: username,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: password,
              decoration: const InputDecoration(
                labelText: 'Password (opsional)',
              ),
              obscureText: true,
            ),
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: phone,
              decoration: const InputDecoration(labelText: 'Telepon'),
            ),
            TextField(
              controller: userid,
              decoration: const InputDecoration(labelText: 'User ID'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              final data = {
                'username': username.text,
                'name': name.text,
              };

              // hanya update password kalau diisi
              if (password.text.isNotEmpty) {
                data['password'] = password.text;
              }

              try {
                await context.read<UserProvider>().updateUser(user['id'], data);

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Akun berhasil diupdate'),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString()),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, Map<String, dynamic> user) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Akun'),
        content: Text(
          'Yakin ingin menghapus akun "${user['name']}"?\n'
          'Tindakan ini tidak bisa dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () async {
              Navigator.pop(context);

              try {
                await context.read<UserProvider>().deleteUser(user['id']);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Akun berhasil dihapus'),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString()),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
