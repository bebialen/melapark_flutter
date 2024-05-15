import 'package:flutter/material.dart';
import 'package:winpark/blocks/getenterprisedetails/remote_getenterprisedetails_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/models/getcompanydetailsmodel.dart';

import '../../models/getenterprisedetailsmodel.dart';
class SearchBarApp extends StatefulWidget {
  final GetEnterpriseDetailsResponse? getEnterpriseDetailsApiResponse;
  const SearchBarApp({Key? key, this.getEnterpriseDetailsApiResponse}) : super(key: key);

  @override
  State<SearchBarApp> createState() => _SearchBarAppState();
}

class _SearchBarAppState extends State<SearchBarApp> {
  TextEditingController _controller = TextEditingController();
  // List<String> _filteredOptions = [];
  //
  // @override
  // void initState() {
  // super.initState();
  // if (widget.getEnterpriseDetailsResponse != null) {
  // _filteredOptions.addAll(widget.getEnterpriseDetailsResponse!.organizations
  //     ?.map((org) => org.orgName ?? '') // Handle nullable strings
  //     .toList() ?? []); // Use empty list as fallback
  // }
  // } void _filterOptions(String query) {
  //   setState(() {
  //     _filteredOptions = widget.getEnterpriseDetailsResponse?.organizations
  //         ?.where((org) =>
  //     org.orgName?.toLowerCase().contains(query.toLowerCase()) ?? false) // Use null-aware operator and provide a default value
  //         .map((org) => org.orgName ?? '') // Handle nullable strings
  //         .toList() ?? []; // Use empty list as fallback
  //
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Material(
              child: TextFormField(
                controller: _controller,
                //  onChanged: _filterOptions,
                decoration: InputDecoration(
                  hintText: 'Search here ',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(0),
                    borderSide: BorderSide(color: background_black),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15, // Adjust the vertical padding as needed
                    horizontal: 20, // Adjust the horizontal padding as needed
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: Material(
                child: ListView.separated(
                  itemCount: widget.getEnterpriseDetailsApiResponse?.organizations.length?? 0,
                  //   itemCount: _filteredOptions.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 0.5, // Specify the height of the divider
                    //     thickness: 1, // Optionally, specify the thickness of the divider
                  ), // Add a divider between each item

                  itemBuilder: (context, index) {
                    return Material(
                      child: ListTile(
                        title: Text(widget.getEnterpriseDetailsApiResponse!.organizations[index].orgname??''),
                        //   title: Text(_filteredOptions[index]),
                        // You can add onTap logic here
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
