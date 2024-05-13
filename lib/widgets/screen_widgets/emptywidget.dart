
import 'package:flutter/material.dart';

class EmptyWidget extends StatelessWidget {
  final String title;
  final Image image;

  const EmptyWidget({
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          image,
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
                fontSize: 16,
                fontFamily: 'Montserrat-Regular'
            ),
          ),
        ],
      ),
    );
  }
}
