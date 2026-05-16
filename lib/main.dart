import 'package:ecom_app/pages/intro_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/cart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Cart(),
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const IntroPage(),
        builder: (context, widget) {
          if (kIsWeb) {
            return Center(
              child: ClipRect(
                child: SizedBox(
                  width: 402,
                  height: 874,
                  child: widget,
                ),
              ),
            );
          }
          return widget ?? const SizedBox();
        },
      ),
    );
  }
}