import 'package:flutter/material.dart';
import 'package:flutter_quiz_ecommeric/provider/auth_provider.dart';
import 'package:flutter_quiz_ecommeric/screen/home_screen.dart';
import 'package:flutter_quiz_ecommeric/screen/login_screen.dart';
import 'package:flutter_quiz_ecommeric/screen/signup_screen.dart';
import 'package:flutter_quiz_ecommeric/widget/custom_textfield.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> fromKey = GlobalKey<FormState>();

  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobj = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: Text(
          "Sign Up Page",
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
                "Register",
                textAlign: .center,
                style: TextStyle(color: Colors.black, fontWeight: .bold),
              ),
              SizedBox(height: 10),
              CustomTextfield(
                label: "Name",
                prefixIcon: Icons.person,
                contrroler: name,
              ),
              SizedBox(height: 5),
              CustomTextfield(
                label: "Email",
                prefixIcon: Icons.email,
                contrroler: email,
              ),
              SizedBox(height: 5),
              CustomTextfield(
                label: "phone",
                prefixIcon: Icons.phone,
                contrroler: phone,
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
                    final bool success = await providerobj.registerprovider(
                      email: email.text,
                      password: password.text,
                      name: name.text,
                      phone: phone.text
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
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    }
                  }
                },
                child: Text(
                  "Sign Up",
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
                    "Already have account ?",
                    style: TextStyle(color: Colors.grey.shade500),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Login",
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
