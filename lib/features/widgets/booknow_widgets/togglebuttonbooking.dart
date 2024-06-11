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
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return ToggleButtons(
                        selectedBorderColor: booking_green,
                        borderColor: booking_green,
                        constraints: BoxConstraints.expand(
                            width: (constraints.maxWidth / 2) - 2),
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
                        color: Theme.of(context).primaryColor,
                        isSelected: _selectedBooking,

                        children: [
                          Text(
                            AppLocalizations.of(context)!.bookNow,
                            style: TextStyle(fontSize: 15),
                            softWrap: true,textAlign: TextAlign.center,
                          ),
                          Text(
                            AppLocalizations.of(context)!.bookLater,
                            style: TextStyle(fontSize: 15),
                            softWrap: true,
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          // Add some vertical spacing between the ToggleButtons and the DefaultPillButton
        ],
      ),
    );
  }
}
