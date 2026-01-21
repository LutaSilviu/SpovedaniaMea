import 'package:flutter/material.dart';

class BackgroundChurch extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: IgnorePointer(
        child: Image.asset(
          'assets/illustrations/church.png',
          //   height: 180,
          width: double.infinity,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
