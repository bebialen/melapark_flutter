// // import 'package:flutter/material.dart';
// // import 'package:winpark/models/getenterprisedetailsmodel.dart';
// //
// // class SearchFilterTextFormField extends StatelessWidget {
// //   final GetEnterpriseDetailsResponse? getEnterpriseDetailsResponse;
// //
// //   const SearchFilterTextFormField({Key? key, this.getEnterpriseDetailsResponse}) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     TextEditingController _controller = TextEditingController();
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back),
// //           onPressed: () {
// //             Navigator.of(context).pop();
// //           },
// //         ),
// //       ),
// //       body: Container(
// //         padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Material(
// //               child: TextFormField(
// //                 controller: _controller,
// //                 onChanged: (value) {
// //                   // Implement your filter logic here based on the value entered
// //                   // You might want to use setState to update the UI
// //                 },
// //                 decoration: InputDecoration(
// //                   hintText: 'Search here',
// //                   prefixIcon: Icon(Icons.search),
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(0),
// //                     borderSide: BorderSide(color: Colors.black),
// //                   ),
// //                   contentPadding: const EdgeInsets.symmetric(
// //                     vertical: 15,
// //                     horizontal: 20,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //
// //             SizedBox(height: 10),
// //             Expanded(
// //               child: Material(
// //                 child: ListView.separated(
// //                   separatorBuilder: (context, index) => Divider(),
// //                   itemBuilder: (context, index) {
// //                     final enterprises=getEnterpriseDetailsResponse?.organizations[index];
// //
// //                     return ListTile(
// //                       title: Text(enterprises?.orgname ?? ''),
// //                     );
// //                   },
// //                   itemCount: getEnterpriseDetailsResponse?.organizations.length ?? 0,
// //
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:ui';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:winpark/core/constants/Ui_Colors.dart';
// import 'package:winpark/core/constants/text_constants.dart';
// import 'package:winpark/models/getcompanydetailsmodel.dart';
// import 'package:winpark/models/notification_model.dart';
// import 'package:winpark/widgets/screen_widgets/emptywidget.dart';
//
// import '../../../models/getenterprisedetailsmodel.dart';
//
//
// class SearchFilterTextFormField extends StatelessWidget {
//   final GetCompanyDetailsApiResponse? getCompanyDetailsApiResponse;
//   const SearchFilterTextFormField({Key? key, this.getCompanyDetailsApiResponse})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // if (getCompanyDetailsApiResponse?.getCompanyDetails.isEmpty ?? true) {
//     //   // If bookingDetails is empty, show the EmptyWidget
//     //   return EmptyWidget(
//     //     title: noNotification,
//     //     image: Image.asset(
//     //       'assets/images/no_notification.png',
//     //       height: 80,
//     //       width: 80,), // Provide actual path
//     //   );
//     // } else {
//       return ListView.builder(
//         padding: EdgeInsets.all(0),
//         itemBuilder: (context, index) {
//           final company = getCompanyDetailsApiResponse?.getCompanyDetails[index];
//           return Container(
//             padding: const EdgeInsets.all(10),
//             margin: const EdgeInsets.only(left: 12, top: 15, right: 12, bottom: 0),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10.0),
//               color: booking_white,
//               boxShadow: const [
//                 BoxShadow(
//                   color: Color.fromRGBO(0, 0, 0, 0.23),
//                   offset: Offset(0, 0),
//                   blurRadius: 3,
//                 ),
//               ],
//             ),
//             child: Card(
//               color: booking_white, // Set the background color to white
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//               elevation: 0,
//               shadowColor: booking_white, // Change the shadow color to white
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           company?.orgid as String,
//                           style: const TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.bold,
//                             color:dimblack,
//                             fontFamily: 'Montserrat-Bold',
//                           ),
//                         ),
//                       ],
//                     ),
//                     if (company?.orgname != null)
//                       Container(
//                         margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
//                         child: Text(
//                           company?.orgname?? '',
//                           style: const TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w500,
//                               color: dimblack,
//                               fontFamily: 'Montserrat-Bold'),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//         itemCount: getCompanyDetailsApiResponse?.getCompanyDetails.length,
//       );
//     }
//   }
// // }
