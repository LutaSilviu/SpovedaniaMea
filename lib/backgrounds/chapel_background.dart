import 'package:flutter/material.dart';

class BackgroundChapel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: IgnorePointer(
        child: Image.asset(
          'assets/illustrations/chapel.png',
          //   height: 180,
          width: double.infinity,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
