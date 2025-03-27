import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../blocks/map_switch_block/map_switch_block.dart';
import '../screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/swich.dart';

class AppBarBuilder {
  static AppBar buildAppBar(BuildContext context,
      {required Widget title,
        bool? showDrawer,
        bool? showMap,
        void Function()? openDrawer}) {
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

          // Positioned(
          //
          //   // bottom: 20,
          //   top: 30.h,
          //
          //
          //   left: 15,
          //   child: Image.asset(
          //     "assets/images/csml_appbar_img.png",
          //     color: Colors.green.shade900,
          //     height: 30, // Adjust the height as needed
          //     width: 40, // Adjust the width as needed
          //     fit: BoxFit.contain, // Ensures the image fits well
          //   ),),
          // Positioned(
          //
          //   // bottom: 20,
          //   top: 30.h,
          //
          //
          //   left: 15,
          //   child: Image.asset(
          //     "assets/images/csml_appbar_img.png",
          //     color: Colors.green.shade900,
          //     height: 30, // Adjust the height as needed
          //     width: 40, // Adjust the width as needed
          //     fit: BoxFit.contain, // Ensures the image fits well
          //   ),),

          // Positioned(
          //   top: MediaQuery.of(context).size.height > 400?25.h:30.h,
          //   left: 15.w, // Make left padding responsive
          //   child: Image.asset(
          //     "assets/images/csml_appbar_img.png",
          //     color: Colors.green.shade900,
          //     height: MediaQuery.of(context).size.height > 400 ? 35.h : 35.h,
          //     width: MediaQuery.of(context).size.width > 300 ? 40.w : 40.w, // Make width responsive
          //     fit: BoxFit.contain,
          //   ),
          // ),



          (showMap != null && showMap)
              ? BlocBuilder<MapSwitchBloc, bool>(
            builder: (context, isMapVisible) {
              return Positioned(
                bottom: 20,
                right: 4,
                child: BlocBuilder<MapSwitchBloc, bool>(
                    builder: (context, isMapVisible) {
                      return Row(
                        children: [
                          Text(
                            AppLocalizations.of(context)!.
                            map,
                            style: TextStyle(color: Colors.white),
                          ),
                          SwitchExample(
                            defaultValue: isMapVisible,
                            onChanged: (value) {
                              context
                                  .read<MapSwitchBloc>()
                                  .add(SwitchEvent.Toggle);
                            },
                          )
                        ],
                      );
                    }),
              );
            },
          )
              : const SizedBox(),
          showDrawer == true
              ? Positioned(
            bottom: 20,
            left: 4,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                // Add your onTap logic here, for example, navigate to another screen
                if (openDrawer != null) {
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
          Positioned(
              child: title,
              bottom: 30,
              left: showDrawer != null && showDrawer ? 60 : 10)
        ],
      ),
      toolbarHeight: appBarHeight,
    );
  }
}