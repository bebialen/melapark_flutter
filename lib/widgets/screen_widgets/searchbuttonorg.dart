import 'package:flutter/material.dart';
import 'package:winpark/models/getenterprisedetailsmodel.dart';

class SearchBarApp extends StatefulWidget {
  final GetEnterpriseDetailsApiResponse? getEnterpriseDetailsApiResponse;

  const SearchBarApp({Key? key, this.getEnterpriseDetailsApiResponse}) : super(key: key);

  @override
  State<SearchBarApp> createState() => _SearchBarAppState();
}

class _SearchBarAppState extends State<SearchBarApp> {
  List<GetEnterpriseDetailsApiResponse> enterprises = []; // List to hold enterprise details

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          padding: const EdgeInsets.fromLTRB(0,60, 0, 0),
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
                    hintText: 'Search here', // Set the hintText
                  );
                },
                suggestionsBuilder: (BuildContext context, SearchController controller) {
                  return List.generate(5, (int index) {
                    final String item = 'item $index';
                    return ListTile(
                      title: Text(item),
                      onTap: () {
                        setState(() {
                          controller.closeView(item);
                        });
                      },
                    );
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
