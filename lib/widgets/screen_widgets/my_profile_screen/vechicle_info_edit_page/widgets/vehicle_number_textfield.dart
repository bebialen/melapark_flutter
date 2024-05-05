import 'package:flutter/material.dart';

import '../../../../Custom_list.dart';

class VehicleNumberTextField extends StatelessWidget {
  final String? hintText1;
  final String? labelText1;
  final bool obscureText1;
  final String? hintText2;
  final String? labelText2;
  final bool obscureText2;
  final String? hintText3;
  final String? labelText3;
  final bool obscureText3;
  final String? initialText1;
  final String? initialText2;
  final String? initialText3;

  const VehicleNumberTextField({
    Key? key,
    this.hintText1,
    this.labelText1,
    this.obscureText1 = false,
    this.hintText2,
    this.labelText2,
    this.obscureText2 = false,
    this.hintText3,
    this.labelText3,
    this.obscureText3 = false,
    this.initialText1,
    this.initialText2,
    this.initialText3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.fromLTRB(50, 0, 100, 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    // obscureText: obscureText,
                    controller: TextEditingController(text: initialText1),
                    decoration: InputDecoration(
                      // hintText: hintText1,
                      // labelText: labelText1,
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: EdgeInsets.symmetric(horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: green_lg),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10), // Add spacing between text fields
                Expanded(
                  child: TextField(
                    // obscureText: obscureText,
                    controller: TextEditingController(text: initialText2),
                    decoration: InputDecoration(
                      // hintText: hintText2,
                      // labelText: labelText2,
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: EdgeInsets.symmetric(horizontal: 5),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.green),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10), // Add spacing between text fields
                Expanded(
                  flex: 2,
                  child: TextField(
                    // obscureText: obscureText,
                    controller: TextEditingController(text: initialText3),
                    decoration: InputDecoration(
                      // hintText: hintText3,
                      // labelText: labelText3,
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: EdgeInsets.symmetric(horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.lightGreen),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
