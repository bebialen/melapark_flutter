// import 'package:flutter/cupertino.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:go_router/go_router.dart';
// import 'package:parkochi/core/constants/Ui_Colors.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// class SupportScreen extends StatefulWidget {
//   const SupportScreen({Key? key}) : super(key: key);
//
//   @override
//   State<SupportScreen> createState() => _SupportScreenState();
// }
//
// class _SupportScreenState extends State<SupportScreen> {
//   late final WebViewController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = WebViewController();
//     _controller.loadFlutterAsset('assets/html/support.html');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var currentLocale = Localizations.localeOf(context);  //Adjusted fontsize according to the language
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(toolbarHeight: 40,
//             pinned: true,
//             backgroundColor: Theme.of(context).primaryColorDark,
//             expandedHeight: 180,
//             leading: Container(
//               padding: EdgeInsets.fromLTRB(0, 0, 0, 0), // Adjust the top padding as needed Center(
//               child: IconButton(
//                 onPressed: () {
//                   context.pop();
//                 },
//                 icon: Icon(
//                   Icons.arrow_back,
//                   color: booking_white,
//                 ),
//                 highlightColor: Colors.cyan,
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               title: LayoutBuilder(
//                 builder: (BuildContext context, BoxConstraints constraints) {
//                   double scale = 1.0;
//                   double minFontSize = 20; // Minimum font size
//                   double fontSize = 22; // Original font size
//
//                   if (constraints.maxHeight < 100) {
//                     scale = constraints.maxHeight / 100;
//                     if (fontSize * scale < minFontSize) {
//                       scale = minFontSize / fontSize;
//                     }
//                   }
//
//                   return Transform.scale(
//                     scale: scale,
//                     alignment: Alignment.topRight,
//                     child: Container(
//                       padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                    AppLocalizations.of(context)!.support_Help,
//                             textAlign: TextAlign.start,
//                             style: TextStyle(fontFamily: "Monserrat-Regular",
//                               color: Theme.of(context).scaffoldBackgroundColor,
//                              // fontSize: 22 * scale,
//                               fontSize: currentLocale.languageCode == 'ta'
//                                   ? 18 * scale
//                                   : currentLocale.languageCode == 'ml'
//                                   ? 18 * scale
//                                   : currentLocale.languageCode == 'hi'
//                                   ? 18 * scale
//                                   : 22.0,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               background: Container(
//                 padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
//                 child: Image.asset(
//                   'assets/images/support_bg.jpg',
//                   fit: BoxFit.fill,
//                 ),
//               ),
//               stretchModes: const [StretchMode.fadeTitle],
//               collapseMode: CollapseMode.parallax,
//               titlePadding:
//                   const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             ),
//           ),
//           SliverToBoxAdapter(
//             child: Container(
//               height: MediaQuery.of(context).size.height, // Set a finite height
//               child: Center(
//                 child: WebViewWidget(
//
//
//                   controller: _controller,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// }
