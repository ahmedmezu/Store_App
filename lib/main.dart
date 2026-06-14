import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:new_test1/models/cart.dart';
import 'package:new_test1/pages/intro_page.dart';
import 'package:provider/provider.dart';

void main() async {
  runApp(const MyApp());
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Cart(),
      builder: (context, child) => const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: IntroPage(),
      ),
    );
  }
}
