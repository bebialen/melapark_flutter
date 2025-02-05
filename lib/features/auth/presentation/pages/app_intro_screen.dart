import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/core/constants/asset_constants.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/constants/text_constants.dart';

class AppIntroScreen extends StatefulWidget {
  const AppIntroScreen({super.key});
  @override
  State<AppIntroScreen> createState() => _AppIntroScreenState();
}

class _AppIntroScreenState extends State<AppIntroScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd() {
    context.go(RouterPath.login);
  }

  Widget _buildImage(String assetName, [double width = 250]) {
    return Image.asset(assetName, width: width);
  }

  @override
  Widget build(BuildContext context) {
    const bodyStyle = TextStyle(fontSize: 19.0);
    var pageDecoration = PageDecoration(
      titleTextStyle:
          const TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: bodyStyle,
      bodyPadding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Theme.of(context).scaffoldBackgroundColor,
      imagePadding: EdgeInsets.zero,
    );

    return Scaffold(
      body: IntroductionScreen(
        key: introKey,
        globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
        allowImplicitScrolling: false,
        autoScrollDuration: 500000,
        //   infiniteAutoScroll: false,
        //  freeze: true,
        pages: [
          PageViewModel(
            title: AppLocalizations.of(context)!.easyParking,
            image: _buildImage(AssetsConstants.parking),
            decoration: pageDecoration,
            bodyWidget: Text(
              AppLocalizations.of(context)!.parkVehicle,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: booking_grey),
            ),
          ),
          PageViewModel(
            title: AppLocalizations.of(context)!.vat,
            image: _buildImage(AssetsConstants.services),
            decoration: pageDecoration,
            bodyWidget: Text(
              AppLocalizations.of(context)!.para1,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: booking_grey),
            ),
          ),
          PageViewModel(
            title: AppLocalizations.of(context)!.easyPayment,
            image: _buildImage(AssetsConstants.payment),
            decoration: pageDecoration,
            bodyWidget: Text(
              AppLocalizations.of(context)!.para2,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: booking_grey),
            ),
          ),
        ],
        onDone: () => _onIntroEnd(),
        onSkip: () => _onIntroEnd(),
        showSkipButton: true,
        skipOrBackFlex: 0,
        nextFlex: 0,
        showBackButton: false,
        //rtl: true, // Display as right-to-left
        back: const Icon(Icons.arrow_back),
        skip: Text(AppLocalizations.of(context)!.skip,
            style:
                TextStyle(fontWeight: FontWeight.w600, color: Theme.of(context).indicatorColor)),
        next: Text(AppLocalizations.of(context)!.next,
            style:
                TextStyle(fontWeight: FontWeight.w600, color: Theme.of(context).indicatorColor)),
        done: Text(AppLocalizations.of(context)!.done,
            style:
                TextStyle(fontWeight: FontWeight.w600, color:Theme.of(context).indicatorColor)),
        curve: Curves.fastLinearToSlowEaseIn,
        controlsMargin: const EdgeInsets.all(16),
        controlsPadding: kIsWeb
            ? const EdgeInsets.all(12.0)
            : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
        dotsDecorator:  DotsDecorator(
          size: Size(10.0, 10.0),
          color: Colors.grey,
          activeSize: Size(22.0, 10.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
        ),
      ),
    );
  }
}
