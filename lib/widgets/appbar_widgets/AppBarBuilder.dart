import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppBarBuilder {
  static AppBar buildAppBar(BuildContext context,
      {required Widget title, bool? showDrawer, void Function()? openDrawer}) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;

    return AppBar(
      // title: title,
      leading: Container(),
      flexibleSpace: Stack(

        alignment: Alignment.bottomLeft,
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/home_img_bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          showDrawer == true
              ? Positioned(
            bottom: 20,
            left: 4,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                // Add your onTap logic here, for example, navigate to another screen
                if(openDrawer != null) {
                  openDrawer();
                }
              },
              child: Container(
                // decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1)),
                padding: EdgeInsets.fromLTRB(8, 16, 16, 8),
                child: Image.asset(
                  'assets/images/menu_icon.png',
                  width: 30,
                ),
              ),
            ),
          )
              : SizedBox(),
          Positioned(child: title, bottom: 30, left: showDrawer != null && showDrawer ? 60 : 10)
        ],
      ),
      toolbarHeight: appBarHeight,
    );
  }
}
