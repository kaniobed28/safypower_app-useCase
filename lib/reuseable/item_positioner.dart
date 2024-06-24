import 'package:flutter/material.dart';

class ItemPositioner extends StatelessWidget {
  final double sizeFromBottomFactor;
  final dynamic itemPositionerChild;
  const ItemPositioner({
    super.key,
    required this.sizeFromBottomFactor,
    required this.itemPositionerChild,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: MediaQuery.of(context).size.height * sizeFromBottomFactor,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: itemPositionerChild,
            ),
          ],
        ),
      ),
    );
  }
}