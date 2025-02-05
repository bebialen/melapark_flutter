import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/map_switch_block/map_switch_block.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/swich.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
