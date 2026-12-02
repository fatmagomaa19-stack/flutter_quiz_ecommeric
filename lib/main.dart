import 'package:flutter/material.dart';
import 'package:flutter_quiz_ecommeric/provider/auth_provider.dart';
import 'package:flutter_quiz_ecommeric/provider/cart_provider.dart';
import 'package:flutter_quiz_ecommeric/provider/product_provider.dart';
import 'package:flutter_quiz_ecommeric/screen/signup_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SignupScreen(),
      ),
    );
  }
}
