import 'package:flutter/material.dart';
import 'package:winpark/models/getorgdetailsmodel.dart';
import 'package:getwidget/getwidget.dart';
import '../../core/constants/text_constants.dart';
import 'ClickTextFieldOrg.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/types/gf_button_type.dart';

class EditOrgDetailsWidget extends StatefulWidget {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;

  EditOrgDetailsWidget({Key? key, this.getOrgDetailsApiResponse})
      : super(key: key);

  @override
  _EditOrgDetailsWidgetState createState() => _EditOrgDetailsWidgetState();
}

class _EditOrgDetailsWidgetState extends State<EditOrgDetailsWidget> {
  bool showAdditionalWidget = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        Text(
          selectOrg, // Add your text here
          style: TextStyle(
            fontSize: 12, // Adjust the font size as needed
          ),
        ),
        SizedBox(height: 20),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: (widget.getOrgDetailsApiResponse?.orgDetails ?? []).map((org) {
                // Split the organization name by space and take the first word
                String firstWord = org.orgname.split(' ')[0] ?? '';
                return GFButton(
                  onPressed: () {},
                  text: firstWord,
                  shape: GFButtonShape.pills,
                  type: GFButtonType.outline,
                  color: Colors.green,
                );
              }).toList(),
            ),
          ),

        Container(
          // padding: EdgeInsets.symmetric( horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    showAdditionalWidget = !showAdditionalWidget;
                  });
                },
                icon: Icon(Icons.add),
              ),
              Text((clickAddOrg),style:TextStyle(color: Colors.green,))
            ],
          ),
        ),
        if (showAdditionalWidget) AdditionalWidget(getOrgDetailsApiResponse: widget.getOrgDetailsApiResponse),
      ],
    );
  }
}

class AdditionalWidget extends StatelessWidget {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;

  final String? enterpriseName;
  final String? organizationName;
  final String? organizationEmail;
  final String? employeeId;

  const AdditionalWidget({
    Key? key,
    this.enterpriseName,
    this.organizationName,
    this.organizationEmail,
    this.employeeId,
    this.getOrgDetailsApiResponse,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
    Padding(
    padding: EdgeInsets.fromLTRB(10, 20, 10, 0),
        child: SizedBox(
          height: 400, // Add height constraint here
          child: ListView(
            children: [
              for (var orgDetails in getOrgDetailsApiResponse?.orgDetails ?? [])
                if (orgDetails != null)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClickTextFieldOrg(
                        EnterpriseName: orgDetails.entpname ?? "",
                        OrganizationName: orgDetails.orgname ?? '',
                        OrganizationEmail: orgDetails.email ?? '',
                        EmployeeId: orgDetails.empid ?? '',
                      ),
                    //  SizedBox(height: 10),
                    ],
                  ),
            ],
          ),
        ),
    ),
      ],
    );
  }
}