import 'package:flutter/material.dart';

import '../../../../Custom_list.dart';

class VehicleNumberTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final bool obscureText;

  const VehicleNumberTextField({
    Key? key,
    this.hintText,
    this.labelText,
    this.obscureText = false,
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
                  flex:2 ,
                  child: TextField(
                    obscureText: obscureText,
                    decoration: InputDecoration(
                      hintText: hintText,
                      labelText: labelText,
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
                    obscureText: obscureText,
                    decoration: InputDecoration(
                      hintText: hintText,
                      labelText: labelText,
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
                    obscureText: obscureText,
                    decoration: InputDecoration(
                      hintText: hintText,
                      labelText: labelText,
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
