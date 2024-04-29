import 'package:flutter/material.dart';
import 'package:winpark/models/getorgdetailsmodel.dart';
import 'package:getwidget/getwidget.dart';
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
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.getOrgDetailsApiResponse?.orgDetails.map((org) {
                  return GFButton(
                    onPressed: () {},
                    text: org.orgname ?? '',
                    shape: GFButtonShape.pills,
                    type: GFButtonType.outline,
                    color: Colors.green,
                  );
                  // return PillSelector(
                  //   text: vehicle.vehicleNo ?? '',
                  // );
                }).toList() ??
                [],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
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
              Text('Click  ')
            ],
          ),
        ),
        if (showAdditionalWidget) AdditionalWidget(),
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
    if (getOrgDetailsApiResponse == null ||
        getOrgDetailsApiResponse!.orgDetails.isEmpty) {
      // Return a placeholder or an empty widget if getOrgDetailsApiResponse is null or empty
      return SizedBox();
    }

    final orgDetails = getOrgDetailsApiResponse!.orgDetails;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClickTextFieldOrg(
          EnterpriseName:
              getOrgDetailsApiResponse?.orgDetails[1].entpname ?? "",
          OrganizationName:
              getOrgDetailsApiResponse?.orgDetails[1].orgname ?? '',
          OrganizationEmail:
              getOrgDetailsApiResponse?.orgDetails[1].email ?? '',
          EmployeeId: getOrgDetailsApiResponse?.orgDetails[1].empid ?? '',
        ),
        SizedBox(height: 10),
      ],
    );
  }
}


//     if (showAdditionalWidgets) ...[
    // ClickTextFieldOrg(
    // EnterpriseName: widget.getOrgDetailsApiResponse?.orgDetails?[1].entpname ?? '',
    // OrganizationName: widget.getOrgDetailsApiResponse?.orgDetails?[1].orgname ?? '',
    // OrganizationEmail: widget.getOrgDetailsApiResponse?.orgDetails?[1].email ?? '',
    // ),
    // ],
//     );
//   }
// }

// body: Center(
//         child: Container(
//           padding: EdgeInsets.fromLTRB(10, 10, 10, 5),
//           child: Container(
//             width: MediaQuery.of(context).size.width,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Expanded(
//                   flex: 1,
//                   child: SizedBox(
//                   //  height: 40, // Set a fixed height for the ListView
//                     child: ListView.builder(
//                       scrollDirection: Axis.horizontal, // Set scroll direction to horizontal
//                       itemCount: widget.getOrgDetailsApiResponse?.orgDetails.length ?? 1,
//                       itemBuilder: (context, index) {
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                           child: PillSelectorSquareButton(
//                             text:widget.getOrgDetailsApiResponse?.orgDetails[index].orgname ?? '',
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//                 Container(
//                   padding: EdgeInsets.fromLTRB(10, 10, 10, 5),
//                   child: IconButton(
//                     onPressed: () {
//                       setState(() {
//                         showAdditionalWidgets = !showAdditionalWidgets;
//                       });
//                     },
//                     icon: Icon(Icons.add),
//                   ),
//                 ),
//
//                 if (showAdditionalWidgets) ...[
//                   ClickTextFieldOrg(
//                     EnterpriseName: widget.getOrgDetailsApiResponse?.orgDetails[1].entpname?? "",
//                     OrganizationName: widget.getOrgDetailsApiResponse?.orgDetails[1].orgname ?? '',
//                     OrganizationEmail:widget. getOrgDetailsApiResponse?.orgDetails[1].email ?? '',
//                     EmployeeId: widget.getOrgDetailsApiResponse?.orgDetails[1].empid ?? '',
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }