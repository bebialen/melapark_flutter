import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/text_constants.dart';
import '../../../widgets/screen_widgets/buttons/default_pillbutton.dart';


class ToggleButtonsSample extends StatefulWidget {
  final void Function(int)? onIndexChanged;
  ToggleButtonsSample({Key? key, this.onIndexChanged}) : super(key: key);

  @override
  State<ToggleButtonsSample> createState() => _ToggleButtonsSampleState();
}

class _ToggleButtonsSampleState extends State<ToggleButtonsSample> {
  final List<bool> _selectedBooking = <bool>[true, false];

  // Getter method to access _selectedBooking
  List<bool> get selectedBooking => _selectedBooking;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
// <<<<<<< HEAD
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).splashColor, width: 2.0),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: ToggleButtons(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    onPressed: (int index) {
                      setState(() {
                        for (int i = 0; i < _selectedBooking.length; i++) {
                          _selectedBooking[i] = i == index;
                        }
                      });
                      if (widget.onIndexChanged != null) {
                        widget.onIndexChanged!(index);
                      }
                    },
                    selectedColor: booking_white,
                    fillColor: booking_green,
                    isSelected: _selectedBooking,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
                        child: Text(
                          AppLocalizations.of(context)!.bookNow,
                          style: TextStyle(
                            fontSize: 15,
                            color: _selectedBooking[0] ? Colors.white : Theme.of(context).secondaryHeaderColor,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
                        child: Text(
                          AppLocalizations.of(context)!.bookLater,
                          style: TextStyle(
                            fontSize: 15,
                            color: _selectedBooking[1] ? Colors.white : Theme.of(context).secondaryHeaderColor,
                          ),
                        ),
                      ),
                    ],
                  ),
// =======
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.all(4.0),
//                   child: LayoutBuilder(builder: (context, constraints) {
//                     return ToggleButtons(
//                       selectedBorderColor: booking_green,
//                       borderColor: booking_green,
//                       constraints: BoxConstraints.expand(
//                           width: (constraints.maxWidth / 2) - 2),
//                       borderRadius: BorderRadius.all(Radius.circular(20)),
//                       onPressed: (int index) {
//                         setState(() {
//                           for (int i = 0; i < _selectedBooking.length; i++) {
//                             _selectedBooking[i] = i == index;
//                           }
//                         });
//                         if (widget.onIndexChanged != null) {
//                           widget.onIndexChanged!(index);
//                         }
//                       },
//                       selectedColor: booking_white,
//                       fillColor: booking_green,
//                       isSelected: _selectedBooking,
//                       children: [
//                         Text(
//                           AppLocalizations.of(context)!.bookNow,
//                           style: TextStyle(fontSize: 15),
//                           // overflow: TextOverflow.clip,
//                           //  maxLines: 2,
//                           softWrap: true,
//                         ),
//                         Text(
//                           AppLocalizations.of(context)!.bookLater,
//                           style: TextStyle(fontSize: 15),
//                           //  overflow: TextOverflow.clip,
//                           softWrap: true,
//                         ),
//                       ],
//                     );
//                   }),
// >>>>>>> b5e58ecd8181f9a0ba993fd634c3298a065ffd70
                ),
              ),
            ],
          ),
          // Add some vertical spacing between the ToggleButtons and the DefaultPillButton
        ],
      ),
// <<<<<<< HEAD
// =======
//         child: Column(
//           children: [
//             Row(
//               mainAxisSize: MainAxisSize.min,
//               children: <Widget>[
//                 Expanded(
//
//                     child: Padding(
//                       padding: const EdgeInsets.all(4.0),
//                       child: Expanded(
//                         child: LayoutBuilder(
//                           builder: (context,constraints) {
//                             return ToggleButtons(selectedBorderColor: booking_green,
//                               borderColor: booking_green,
//                               constraints: BoxConstraints.expand(width: (constraints.maxWidth/2)-2),
//                               borderRadius: BorderRadius.all(Radius.circular(20)),
//                               onPressed: (int index) {
//                                 setState(() {
//                                   for (int i = 0; i < _selectedBooking.length; i++) {
//                                     _selectedBooking[i] = i == index;
//                                   }
//                                 });
//                                 if(widget.onIndexChanged != null){
//                                   widget.onIndexChanged!(index);
//                                 }
//                               },
//                               selectedColor: booking_white,
//                               fillColor: booking_green,
//                               isSelected: _selectedBooking,
//                               children: [
//
//                                 Text(
//                                   AppLocalizations.of(context)!.bookNow,
//                                   style: TextStyle(fontSize: 15),
//                                  // overflow: TextOverflow.clip,
//                                  //  maxLines: 2,
//                                   softWrap: true,
//                                 ),
//
//                                 Text(
//                                   AppLocalizations.of(context)!.bookLater,
//                                   style: TextStyle(fontSize: 15),
//                                 //  overflow: TextOverflow.clip,
//                                   softWrap: true,
//
//                                 ),
//                               ],
//                             );
//                           }
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             // Add some vertical spacing between the ToggleButtons and the DefaultPillButton
//           ],
//         ),
// >>>>>>> df17145348e5dcb991ccf05f408246687cc0cfa1

    );
  }
}









// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
// import '../../../core/constants/Ui_Colors.dart';
// import '../../../core/constants/text_constants.dart';
// import '../../../widgets/screen_widgets/buttons/default_pillbutton.dart';
//
//
// // List<Widget> booking = <Widget>[
// //   Padding(
// //     padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
// //     child:  Text(
// //       AppLocalizations.of(context)!.bookNow,
// //       style: TextStyle(fontSize: 15),
// //     ),
// //   ),
// //   Padding(
// //     padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
// //     child:  Text(
// //       AppLocalizations.of(context)!.bookLater,
// //       style: TextStyle(fontSize: 15),
// //     ),
// //   ),
// // ];
//
// class ToggleButtonsSample extends StatefulWidget {
//   final void Function(int)? onIndexChanged;
//   ToggleButtonsSample({Key? key, this.onIndexChanged}) : super(key: key);
//
//   @override
//   State<ToggleButtonsSample> createState() => _ToggleButtonsSampleState();
// }
//
// class _ToggleButtonsSampleState extends State<ToggleButtonsSample> {
//   final List<bool> _selectedBooking = <bool>[true, false];
//
//   // Getter method to access _selectedBooking
//   List<bool> get selectedBooking => _selectedBooking;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//         child: Column(
//           children: [
//             Row(
//               mainAxisSize: MainAxisSize.min,
//               children: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 5),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(color: booking_green,width: 2.0),
//                       borderRadius: BorderRadius.circular(24),
//                     ),
//                     child: ToggleButtons(
//                       borderRadius: BorderRadius.all(Radius.circular(20)),
//                       onPressed: (int index) {
//                         setState(() {
//                           for (int i = 0; i < _selectedBooking.length; i++) {
//                             _selectedBooking[i] = i == index;
//                           }
//                         });
//                         if(widget.onIndexChanged != null){
//                           widget.onIndexChanged!(index);
//                         }
//                       },
//                       selectedColor: booking_white,
//                       fillColor: booking_green,
//                       isSelected: _selectedBooking,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
//                           child:  Text(
//                             AppLocalizations.of(context)!.bookNow,
//                             style: TextStyle(fontSize: 15),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
//                           child:  Text(
//                             AppLocalizations.of(context)!.bookLater,
//                             style: TextStyle(fontSize: 15),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             // Add some vertical spacing between the ToggleButtons and the DefaultPillButton
//           ],
//         ),
//     );
//   }
// }
