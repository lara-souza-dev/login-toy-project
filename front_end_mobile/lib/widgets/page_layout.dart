import 'package:flutter/material.dart';

class PageLayout extends StatelessWidget {
  final Widget child;
  
  const PageLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFF009DAF),
              Color(0xFF7E4E93),
            ],
          ),
        ),
        child: Center(
          child: Container(
            width: 300,
            height: 650,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}