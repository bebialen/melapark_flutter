import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_geteneterprisedetails_state.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../models/getenterprisedetailsmodel.dart';

class SearchBarApp extends StatefulWidget {
  const SearchBarApp({Key? key}) : super(key: key);

  @override
  State<SearchBarApp> createState() => _SearchBarAppState();
}

class _SearchBarAppState extends State<SearchBarApp> {
  TextEditingController _controller = TextEditingController();
  List<Organization>? _filteredOrganizations;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(surfaceTintColor: booking_white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,color: booking_green,),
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
            TextFormField(
              controller: _controller,
              onChanged: (_) {
                setState(() {}); // Trigger rebuild to update filtered list
              },
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.
                searchHere,hintStyle: TextStyle(fontFamily: "Segoe UI",color: booking_grey500),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                  borderSide: const BorderSide(color: background_black),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 15, // Adjust the vertical padding as needed
                  horizontal: 20, // Adjust the horizontal padding as needed
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<RemoteGetEnterpriseDetailsBloc,
                  RemoteGetEnterpriseDetailsState>(
                builder: (_context, state) {
                  _filteredOrganizations =
                      _filterOrganizations(state.getEnterpriseDetailsApiResponse?.organizations ?? []);
                  return ListView.separated(
                    itemCount: _filteredOrganizations?.length ?? 0,
                    separatorBuilder: (context, index) => const Divider(
                      height: 0.5, // Specify the height of the divider
                    ), // Add a divider between each item
                    itemBuilder: (__context, index) {
                      return ListTile(
                        onTap: () {
                          context.pop(_filteredOrganizations?[index]);
                        },
                        title: Text(_filteredOrganizations?[index].orgname ?? '',
                        ),
                        titleTextStyle: TextStyle(color: Theme.of(context).primaryColor,fontFamily: "Segoe UI",),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Organization> _filterOrganizations(List<Organization> organizations) {
    final String query = _controller.text.toLowerCase();
    return organizations.where((organization) => organization.orgname?.toLowerCase().contains(query) ?? false).toList();
  }

}
