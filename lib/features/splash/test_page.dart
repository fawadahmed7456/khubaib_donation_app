import 'package:flutter/material.dart';
import 'package:khubaib_app/cores/helper/theme_helper.dart';
import 'package:khubaib_app/features/splash1/splash_view.dart';

class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const SplashView()));
      },
      child: Container(
        color: ThemeColors.pageBgColor,
      ),
    );
  }
}
