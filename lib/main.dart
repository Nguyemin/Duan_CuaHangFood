import 'package:cuahang_food/auth/login_or_register.dart';
import 'package:cuahang_food/models/restaurant.dart';
import 'package:cuahang_food/themes/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        //theme provider
        ChangeNotifierProvider(create:  (context)=>ThemeProvider()),

        //restauranr provider
        ChangeNotifierProvider(create:  (context)=>Restaurant()),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shop LAPTOP',
      home: const LoginOrRegister(),
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}