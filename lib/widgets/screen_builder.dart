import 'package:flutter/material.dart';
import 'package:winpark/widgets/appbar_widgets/AppBarBuilder.dart';

class ScreenBuilderWidget extends StatelessWidget {
  final Widget child;

  const ScreenBuilderWidget({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topLeft,
      children: [
        SizedBox(
          height: appBarHeight,
          child: AppBarBuilder.buildAppBar(context),
        ),
        Positioned.fill(
          top: appBarHeight - 16,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: child, // Use the passed child widget here
          ),
        )
      ],
    );
  }
}
