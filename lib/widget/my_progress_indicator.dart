import 'package:flutter/material.dart';

class MyProgressIndicator extends StatelessWidget {
  const MyProgressIndicator({super.key, required this.containerSize, this.progressSize=60});

  final double containerSize;
  final double progressSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: containerSize,
      height: containerSize,
      child: Center(
        child: SizedBox(
          height: progressSize,
          width: progressSize,
          child: Image.asset('assets/images/loading.gif'),
        ),
      ),
    );
  }
}
