import 'package:flutter/material.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_button.dart';
import 'admin.dart'; // Import de ta page admin

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f7),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 600,
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                const Text(
                  "Connexion",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 40),

                CustomInput(
                  controller: email,
                  hint: "Email",
                  icon: Icons.email_outlined,
                ),
                const SizedBox(height: 20),

                CustomInput(
                  controller: password,
                  hint: "Mot de passe",
                  icon: Icons.lock_outline,
                  obscure: true,
                ),
                const SizedBox(height: 35),

                // Bouton Se connecter
                CustomButton(
                  label: "Se connecter",
                  onPressed: () {
                    // Navigation vers la page Admin
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AdminPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () => Navigator.pushNamed(context, "/register"),
                  child: const Text("Créer un compte"),
                ),

                TextButton.icon(
                  onPressed: () => Navigator.pushNamed(context, "/admin"),
                  icon: const Icon(Icons.group_outlined),
                  label: const Text("Gérer utilisateurs"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


      