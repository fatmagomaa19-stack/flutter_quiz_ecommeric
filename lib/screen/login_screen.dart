import 'package:flutter/material.dart';
import 'package:flutter_quiz_ecommeric/provider/auth_provider.dart';
import 'package:flutter_quiz_ecommeric/screen/home_screen.dart';
import 'package:flutter_quiz_ecommeric/screen/signup_screen.dart';
import 'package:flutter_quiz_ecommeric/widget/custom_textfield.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> fromKey = GlobalKey<FormState>();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobj = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: Text(
          "Login Page",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Center(
        child: Form(
          key: fromKey,
          child: Column(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              Text(
                "Login",
                textAlign: .center,
                style: TextStyle(color: Colors.black, fontWeight: .bold),
              ),
              SizedBox(height: 10),
              CustomTextfield(
                label: "Email",
                prefixIcon: Icons.email,
                contrroler: email,
              ),
              SizedBox(height: 5),
              CustomTextfield(
                label: "Password",
                prefixIcon: Icons.lock,
                contrroler: password,
                sufixIcon: Icons.visibility,
                obscure: true,
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  if (fromKey.currentState!.validate()) {
                    final bool success = await providerobj.loginprovider(
                      email: email.text,
                      password: password.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          providerobj.auth?.message ?? 'please try agine',
                        ),
                        backgroundColor: success ? Colors.green : Colors.red,
                      ),
                    );
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    }
                  }
                },
                child: Text(
                  "Login",
                  style: TextStyle(color: Colors.white, fontWeight: .bold),
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: .circular(20)),
                  backgroundColor: Colors.pinkAccent,
                ),
              ),
              SizedBox(height: 20),
              Row(
                crossAxisAlignment: .center,
                mainAxisAlignment: .center,
                mainAxisSize: .min,
                children: [
                  Text(
                    "Don't have account ?",
                    style: TextStyle(color: Colors.grey.shade500),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(color: Colors.red, fontWeight: .bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
