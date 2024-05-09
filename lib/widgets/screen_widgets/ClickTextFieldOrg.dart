import 'package:flutter/material.dart';
import 'package:winpark/widgets/screen_widgets/searchbuttonorg.dart';

import '../../core/constants/text_constants.dart';

const Color booking_green = Color(0xFF3E7C0F);

class ClickTextFieldOrg extends StatelessWidget {
  final TextEditingController? controller;
  final String EnterpriseName;
  final String OrganizationName;
  final String OrganizationEmail;
  final String EmployeeId;

  const ClickTextFieldOrg({
    Key? key,
    this.controller,
    required this.EnterpriseName,
    required this.OrganizationName,
    required this.OrganizationEmail,
    required this. EmployeeId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
      return Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SearchBarApp()),
                );
              },
              child: Material(
                child: IgnorePointer(
                  ignoring: true, // Ignore pointer events for the TextFormField
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(15, 50, 15, 0),
                    child: TextFormField(
                      controller: controller,
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: enterpriseName,
                        hintStyle: TextStyle(fontSize: 14), // Set hint color here
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.black,),
                        ),
                        suffixIcon: Icon(Icons.arrow_drop_down),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20), // Add spacing between the TextFormField widgets
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SearchBarApp()),
                );
              },
              child: Material(
                child: IgnorePointer(
                  ignoring: true, // Ignore pointer events for the TextFormField
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                    child: TextFormField(
                      controller: controller,
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: organizationName,
                        hintStyle: TextStyle(fontSize: 14), // Set hint color here
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.black),
                        ),
                        suffixIcon: Icon(Icons.arrow_drop_down),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20), // Add spacing between the TextFormField widgets
            Material(
              child: Container(
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: organizationEmail,
                    labelText: organizationEmail,
                    labelStyle: TextStyle(fontSize: 14,), // Set hint color here
                    hintStyle: TextStyle(fontSize: 14,),
                    fillColor: Colors.grey[200],
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: booking_green),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20), // Add spacing between the TextFormField widgets
            Material(
              child: Container(
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: employeeId,
                    labelText: employeeIdLabel,
                    labelStyle: TextStyle(fontSize: 14,), // Set hint color here
                    hintStyle: TextStyle(fontSize: 14,), // Set hint color here
                    fillColor: Colors.grey[200],
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: booking_green),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }
}
