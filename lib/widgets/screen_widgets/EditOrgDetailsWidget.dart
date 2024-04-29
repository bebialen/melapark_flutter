import 'package:flutter/material.dart';
import 'package:winpark/models/getorgdetailsmodel.dart';
import 'package:getwidget/getwidget.dart';
import 'ClickTextFieldOrg.dart';
class EditOrgDetailsWidget extends StatefulWidget {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;

  EditOrgDetailsWidget({Key? key, this.getOrgDetailsApiResponse})
      : super(key: key);

  @override
  _EditOrgDetailsWidgetState createState() => _EditOrgDetailsWidgetState();
}

class _EditOrgDetailsWidgetState extends State<EditOrgDetailsWidget> {
  bool showAdditionalWidgets = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Organization'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.getOrgDetailsApiResponse?.orgDetails.map((orgDetails) {
              return Container(
                margin: EdgeInsets.all(8.0),
                child: SizedBox(
                  // width: 150, // Adjust width as needed
                  child: GFButton(
                    onPressed: () {},
                    text: orgDetails.orgname ?? '',
                    shape: GFButtonShape.pills,
                    type: GFButtonType.outline,
                    color: Colors.green,
                  ),
                ),
              );
            }).toList() ?? [],
          ),
        ),
        bottomNavigationBar: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  showAdditionalWidgets = !showAdditionalWidgets;
                });
              },
              icon: Icon(Icons.add),
            ),
            Text('Click here to add new Organization')
          ],
        ),
    //    if (showAdditionalWidgets) AdditionalWidget(),
    );
  }
}

class AdditionalWidget extends StatelessWidget {
  const AdditionalWidget({Key? key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClickTextFieldOrg(
          EnterpriseName: 'hi',
          OrganizationName: 'hi',
          OrganizationEmail: 'hi',
          EmployeeId: 'hi',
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
    // EmployeeId: widget.getOrgDetailsApiResponse?.orgDetails?[1].empid ?? '',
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