import 'package:flutter/material.dart';
import '../services/db_helper.dart';

class AdminPage extends StatefulWidget {//AdminPage
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final DBHelper _dbHelper = DBHelper();//DBHelper instance
  List<Map<String, dynamic>> users = [];//list of users

  @override
  void initState() {//initialize state
    super.initState();//call super
    _initializeAdmin();//initialize admin user
  }

  Future<void> _initializeAdmin() async {//create admin if not exists
    final existingUsers = await _dbHelper.getUsers();//get all users
    bool adminExists =//check if admin exists
        existingUsers.any((u) => u['email'] == 'admin@example.com');//check email
    if (!adminExists) {//
      await _dbHelper.insertUser({//insert admin user
        'name': 'Admin',
        'email': 'admin@example.com',
        'password': 'admin123',
      });
    }
    if (!mounted) return;//check if widget is mounted
    await _loadUsers();//
  }

  Future<void> _loadUsers() async {//load users from db
    final loadedUsers = await _dbHelper.getUsers();//get all users
    if (!mounted) return;
    setState(() {
      users = loadedUsers;//update state
    });
  }

  Future<void> _deleteUser(int id) async {
    await _dbHelper.deleteUser(id);
    if (!mounted) return;
    await _loadUsers();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Utilisateur supprimé')),
    );
  }

  Future<void> _addOrEditUser({Map<String, dynamic>? user}) async {
    TextEditingController nameController =
        TextEditingController(text: user?['name'] ?? '');
    TextEditingController emailController =
        TextEditingController(text: user?['email'] ?? '');
    TextEditingController passwordController = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(user == null ? 'Ajouter utilisateur' : 'Modifier utilisateur'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            if (user == null) // mot de passe uniquement à l'ajout
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(labelText: 'Mot de passe'),
                obscureText: true,
              ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Annuler')),
          TextButton(
            onPressed: () async {
              final name = nameController.text.trim();
              final email = emailController.text.trim();
              final password = passwordController.text.trim();

              if (name.isEmpty || email.isEmpty || (user == null && password.isEmpty)) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tous les champs sont obligatoires')),
                );
                return;
              }

              if (user == null) {
                // ajouter
                await _dbHelper.insertUser({
                  'name': name,
                  'email': email,
                  'password': password,
                });
              } else {
                // modifier
                await _dbHelper.updateUser(user['id'], {
                  'name': name,
                  'email': email,
                });
              }

              if (!mounted) return;
              Navigator.of(context).pop();
              await _loadUsers();

              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(user == null ? 'Utilisateur ajouté' : 'Utilisateur modifié')),
              );
            },
            child: Text(user == null ? 'Ajouter' : 'Enregistrer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin - Gestion utilisateurs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Ajouter utilisateur',
            onPressed: () => _addOrEditUser(),
          )
        ],
      ),
      body: users.isEmpty
          ? const Center(child: Text('Aucun utilisateur trouvé'))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(user['name']),
                    subtitle: Text(user['email']),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _addOrEditUser(user: user),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteUser(user['id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
