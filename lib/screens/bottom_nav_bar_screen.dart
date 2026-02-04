import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import 'package:animate_do/animate_do.dart';

import '../widgets/slide_out_down.dart';

class BottomNavBarScreen extends StatefulWidget {
  static const String routeName = "nav bar";

  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    final bottomNavBar = BottomNavBar();

    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.4),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    isVisible = false;
                    setState(() {});
                    Timer(Duration(milliseconds: 700), () {
                      Navigator.pop(context);
                    });
                  },
                  child: Container(color: Colors.transparent),
                ),
              ),
              SizedBox(
                height: screenHeight / 1.8,
                child: isVisible
                    ? SlideInUp(
                  duration: const Duration(milliseconds: 700),
                  from: screenHeight / 1.8,
                  child: bottomNavBar,
                )
                // Tried hard to use animate_do package but it no longer has this function so I implemented it using AI
                    : SlideOutDown(
                  duration: const Duration(milliseconds: 700),
                  from: screenHeight / 1.8,
                  child: bottomNavBar,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
