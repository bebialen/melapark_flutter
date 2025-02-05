import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/widgets/appbar_widgets/AppBarBuilder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ScreenBuilderWidget extends StatelessWidget {
  final Widget child;
  final Widget pageTitle;
  final bool showDrawer;
  final bool showMap;
  final bool isProfileSection;

  final void Function()? openDrawer;

  const ScreenBuilderWidget({
    Key? key,
    required this.pageTitle,
    required this.child,
    this.showDrawer = false,
    this.showMap = false,
    this.isProfileSection = false,
    void Function()? this.openDrawer, // Default value is false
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
          child: AppBarBuilder.buildAppBar(context,
              title: pageTitle,
              showDrawer: showDrawer,
              showMap: showMap,
              openDrawer: openDrawer),
        ),
        Positioned.fill(
          top: appBarHeight - 16,
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: child, // Use the passed child widget here
          ),
        )
      ],
    );
  }
}
