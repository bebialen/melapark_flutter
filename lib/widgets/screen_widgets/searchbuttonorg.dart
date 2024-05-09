import 'package:flutter/material.dart';
import 'package:winpark/models/getenterprisedetailsmodel.dart';

import '../../core/constants/text_constants.dart';

class SearchBarApp extends StatefulWidget {
  final GetEnterpriseDetailsApiResponse? getEnterpriseDetailsApiResponse;

  const SearchBarApp({Key? key, this.getEnterpriseDetailsApiResponse}) : super(key: key);

  @override
  State<SearchBarApp> createState() => _SearchBarAppState();
}

class _SearchBarAppState extends State<SearchBarApp> {
  List<OrganizationModel> enterprises = []; // List to hold enterprise details

  @override
  void initState() {
    super.initState();
    // Initialize enterprises list with data from the API response
    if (widget.getEnterpriseDetailsApiResponse != null) {
      enterprises = widget.getEnterpriseDetailsApiResponse!.organizations;

    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          padding: const EdgeInsets.fromLTRB(0, 60, 0, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SearchAnchor(
                builder: (BuildContext context, SearchController controller) {
                  return SearchBar(
                    controller: controller,
                    padding: const MaterialStatePropertyAll<EdgeInsets>(
                      EdgeInsets.symmetric(horizontal: 16.0),
                    ),
                    onTap: () {
                      controller.openView();
                    },
                    onChanged: (_) {
                      controller.openView();
                    },
                    leading: const Icon(Icons.search),
                    hintText:searchHere, // Set the hintText
                  );
                },
                suggestionsBuilder: (BuildContext context, SearchController controller) {
                  // Return a List of Widgets
                  return List.generate(
                    enterprises.length,
                        (index) {
                      final enterprise = enterprises[index];
                      return ListTile(
                        title: Text(enterprise.orgname),
                        onTap: () {
                          setState(() {
                            controller.closeView(enterprise.orgname);
                          });
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
