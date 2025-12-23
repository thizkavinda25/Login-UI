import 'package:flutter/material.dart';
import 'package:login_ui/providers/auth_provider.dart';
import 'package:login_ui/screens/home.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 11, 11),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Image.network(
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
                'https://cdni.iconscout.com/illustration/premium/thumb/account-login-protection-illustration-svg-download-png-7271014.png',
              ),
              TextField(
                controller: emailController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(255, 22, 22, 22),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: Colors.grey.shade700,
                  ),
                  hint: Text(
                    'Email',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: passwordController,
                obscureText: true,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(255, 22, 22, 22),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(
                    Icons.lock_outline_rounded,
                    color: Colors.grey.shade700,
                  ),
                  hint: Text(
                    'Password',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ),
              ),
              SizedBox(height: 30),
              if (authProvider.error.isNotEmpty)
                Text(
                  authProvider.error,
                  style: TextStyle(color: Colors.redAccent),
                ),

              SizedBox(height: 40),

              GestureDetector(
                onTap: () {
                  authProvider.login(
                    emailController.text,
                    passwordController.text,
                  );
                  if (authProvider.isLoggedIn) {
                    Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Home()),
                  );
                  }
                },
                child: Container(
                  width: screenSize.width * 0.75,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
