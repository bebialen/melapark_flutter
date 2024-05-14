
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/Ui_Colors.dart';
import '../../core/constants/router_constants.dart';
import 'package:winpark/widgets/screen_widgets/searchbuttonorg.dart';

import '../../core/constants/text_constants.dart';

class ClickTextFieldOrg extends StatelessWidget {
  final String EnterpriseName;
  final String OrganizationName;
  final String OrganizationEmail;
  final String EmployeeId;
  final bool isEditable;

  const ClickTextFieldOrg({
    Key? key,
    required this.EnterpriseName,
    required this.OrganizationName,
    required this.OrganizationEmail,
    required this.EmployeeId,
    this.isEditable = true, // Default is editable
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final enterpriseNameController =
    TextEditingController(text: EnterpriseName);
    final organizationNameController =
    TextEditingController(text: OrganizationName);

    return GestureDetector(
      onTap: () {
        if (isEditable) {
          context.pushNamed(RouterPath.searchpage);
        }
      },
      child: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Material(
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: TextFormField(
                  enableInteractiveSelection: false,
                  readOnly: true,
                  controller:
                  enterpriseNameController, // Use the controller here,
                  decoration: InputDecoration(
                    hintText: EnterpriseName,
                    labelText: enterpriseName,
                    hintStyle: TextStyle(fontSize: 14),
                    filled: true,
                    fillColor: booking_white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: background_black),
                    ),
                    suffixIcon: Icon(Icons.arrow_drop_down),
                  ),
                ),
              ),
            ),
            //      ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                if (isEditable) {
                  context.pushNamed(RouterPath.searchpageb);
                }
              },
              child: Material(
                //color: Colors.red,
                child: IgnorePointer(
                  ignoring: !isEditable,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(
                        20, 0, 20, 0), // Disable interaction if not editable
                    child: TextFormField(
                      enableInteractiveSelection: false,
                      readOnly: true,
                      controller:
                      organizationNameController, // Use the controller here
                      decoration: InputDecoration(
                        hintText: OrganizationName,
                        labelText: organizationName,
                        hintStyle: TextStyle(fontSize: 14),
                        filled: true,
                        fillColor: booking_white,
                        contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: background_black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: background_black),
                        ),
                        suffixIcon: Icon(Icons.arrow_drop_down),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            _buildTextFormField(
              hintText: OrganizationEmail,
              labelText: organizationEmail,
              controller: TextEditingController(text: OrganizationEmail),
            ),
            SizedBox(height: 20),
            _buildTextFormField(
              hintText: employeeId,
              labelText: employeeIdLabel,
              controller: TextEditingController(text: EmployeeId),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required String hintText,
    required String labelText,
    required TextEditingController controller,
  }) {
    return Material(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            labelText: labelText,
            filled: true,
            fillColor: booking_white,
            labelStyle: TextStyle(fontSize: 14),
            hintStyle: TextStyle(fontSize: 14),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: background_black),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: booking_green),
            ),
          ),
        ),
      ),
    );
  }
}
